package importjob

import (
	"errors"
	"io"
	"log"
	"net/http"
	"strconv"
	"time"

	"github.com/gin-gonic/gin"
)

type Handler struct {
	repo      Repository
	collector NCBICollector
}

func RegisterAdminRoutes(router *gin.RouterGroup, repo Repository) {
	handler := &Handler{repo: repo, collector: NewNCBIClient()}
	router.GET("", handler.list)
	router.POST("/species", handler.importSpecies)
	router.POST("/ncbi-fungi", handler.importNCBIFungi)
}

type ncbiImportInput struct {
	Limit int `json:"limit"`
}

func (handler *Handler) importNCBIFungi(ctx *gin.Context) {
	var input ncbiImportInput
	if err := ctx.ShouldBindJSON(&input); err != nil && !errors.Is(err, io.EOF) {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": "请求参数无效"})
		return
	}
	if input.Limit == 0 {
		input.Limit = 500
	}
	if input.Limit < 1 || input.Limit > 500 {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": "单次采集数量必须在 1–500 之间"})
		return
	}
	rows, err := handler.collector.FetchFungi(ctx.Request.Context(), input.Limit)
	if err != nil {
		log.Printf("NCBI fungi collection failed: %v", err)
		ctx.JSON(http.StatusBadGateway, gin.H{"message": "NCBI 数据采集失败，请稍后重试"})
		return
	}
	filename := "ncbi-taxonomy-fungi-" + time.Now().UTC().Format("20060102T150405Z")
	batch, err := handler.repo.ImportFromSource(ctx.Request.Context(), filename, "NCBI Taxonomy", rows)
	if err != nil {
		log.Printf("NCBI fungi import failed: %v", err)
		ctx.JSON(http.StatusInternalServerError, gin.H{"message": "NCBI 数据入库失败"})
		return
	}
	// NCBI batches can contain hundreds of verbose source rows. The full row
	// audit remains in PostgreSQL; return only the summary to keep the proxy
	// response small and reliable.
	batch.Rows = nil
	ctx.JSON(http.StatusCreated, batch)
}

func (handler *Handler) importSpecies(ctx *gin.Context) {
	ctx.Request.Body = http.MaxBytesReader(ctx.Writer, ctx.Request.Body, 10<<20)
	fileHeader, err := ctx.FormFile("file")
	if err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": "请选择不超过 10MB 的 CSV 或 XLSX 文件"})
		return
	}
	file, err := fileHeader.Open()
	if err != nil {
		ctx.JSON(400, gin.H{"message": "无法读取上传文件"})
		return
	}
	defer file.Close()
	rows, err := Parse(fileHeader.Filename, file)
	if err != nil {
		status := http.StatusBadRequest
		if !errors.Is(err, ErrUnsupportedFile) {
			status = http.StatusUnprocessableEntity
		}
		ctx.JSON(status, gin.H{"message": err.Error()})
		return
	}
	if len(rows) > 5000 {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": "单次最多导入 5000 行"})
		return
	}
	batch, err := handler.repo.Import(ctx.Request.Context(), fileHeader.Filename, rows)
	if err != nil {
		ctx.JSON(500, gin.H{"message": "import failed"})
		return
	}
	ctx.JSON(http.StatusCreated, batch)
}
func (handler *Handler) list(ctx *gin.Context) {
	limit, _ := strconv.Atoi(ctx.Query("limit"))
	items, err := handler.repo.List(ctx.Request.Context(), limit)
	if err != nil {
		ctx.JSON(500, gin.H{"message": "internal server error"})
		return
	}
	ctx.JSON(200, gin.H{"items": items})
}
