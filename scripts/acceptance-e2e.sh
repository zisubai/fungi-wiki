#!/usr/bin/env bash
set -euo pipefail

API_BASE_URL="${API_BASE_URL:-http://localhost:8080}"
ADMIN_EMAIL="${ADMIN_EMAIL:-acceptance-admin@fungi.local}"
ADMIN_PASSWORD="${ADMIN_PASSWORD:-acceptance-admin-password}"
RUN_ID="${ACCEPTANCE_RUN_ID:-$(date +%s)}"
OPERATOR_EMAIL="acceptance-operator-${RUN_ID}@fungi.local"
EXPERT_EMAIL="acceptance-expert-${RUN_ID}@fungi.local"
MEMBER_EMAIL="acceptance-member-${RUN_ID}@fungi.local"
ACCOUNT_PASSWORD="acceptance-password-123"
PATHWAY_CODE="acceptance-lactate-${RUN_ID}"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

json_value() {
  local expression="$1"
  python3 -c "import json,sys; data=json.load(sys.stdin); value=${expression}; print(value if value is not None else '')"
}

request() {
  local method="$1" path="$2" token="${3:-}" body="${4:-}"
  local args=(--fail --silent --show-error --request "$method" "${API_BASE_URL}${path}" --header 'Content-Type: application/json')
  [[ -n "$token" ]] && args+=(--header "Authorization: Bearer ${token}")
  [[ -n "$body" ]] && args+=(--data "$body")
  curl "${args[@]}"
}

login() {
  local email="$1" password="$2"
  request POST /api/auth/login "" "$(python3 -c 'import json,sys; print(json.dumps({"email":sys.argv[1],"password":sys.argv[2]}))' "$email" "$password")" | json_value "data['token']"
}

echo "[1/10] 检查 API 就绪状态"
request GET /readyz | grep -q '"status":"ready"'

echo "[2/10] 创建运营、专家和普通用户账号"
admin_token="$(login "$ADMIN_EMAIL" "$ADMIN_PASSWORD")"
for account in "${OPERATOR_EMAIL}|运营验收员|operator" "${EXPERT_EMAIL}|专家验收员|expert"; do
  IFS='|' read -r email display_name role <<<"$account"
  payload="$(python3 -c 'import json,sys; print(json.dumps({"email":sys.argv[1],"password":sys.argv[2],"displayName":sys.argv[3],"role":sys.argv[4]}))' "$email" "$ACCOUNT_PASSWORD" "$display_name" "$role")"
  request POST /api/admin/users "$admin_token" "$payload" >/dev/null
done
member_payload="$(python3 -c 'import json,sys; print(json.dumps({"email":sys.argv[1],"password":sys.argv[2],"displayName":"项目验收用户"}))' "$MEMBER_EMAIL" "$ACCOUNT_PASSWORD")"
member_token="$(request POST /api/auth/register "" "$member_payload" | json_value "data['token']")"
operator_token="$(login "$OPERATOR_EMAIL" "$ACCOUNT_PASSWORD")"
expert_token="$(login "$EXPERT_EMAIL" "$ACCOUNT_PASSWORD")"
[[ "$(request GET /api/auth/me "$operator_token" | json_value "data['role']")" == "operator" ]]
[[ "$(request GET /api/auth/me "$expert_token" | json_value "data['role']")" == "expert" ]]
[[ "$(request GET /api/auth/me "$member_token" | json_value "data['role']")" == "member" ]]

echo "[3/10] 运营人员录入代谢通路草稿"
pathway_payload="$(python3 -c 'import json,sys; print(json.dumps({"code":sys.argv[1],"name":"乳酸发酵验收通路","category":"发酵代谢","description":"验证从运营录入到项目关联的完整发布链路。","inputCompounds":["丙酮酸","NADH"],"outputCompounds":["乳酸","NAD+"],"externalDatabase":"MetaCyc","externalId":"ANAEROFRUCAT-PWY","sourceUrl":"https://metacyc.org/","evidenceSummary":"验收用证据摘要，确认来源与输入输出完整。","status":"draft"}))' "$PATHWAY_CODE")"
pathway_json="$(request POST /api/admin/pathways "$operator_token" "$pathway_payload")"
pathway_id="$(printf '%s' "$pathway_json" | json_value "data['id']")"
[[ "$(printf '%s' "$pathway_json" | json_value "data['status']")" == "draft" ]]

echo "[4/10] 提交通路专家审核并验证越权保护"
request POST "/api/admin/audits/pathways/${pathway_id}/submit" "$operator_token" '{}' >/dev/null
audit_json="$(request GET '/api/admin/audits?status=pending' "$expert_token")"
audit_id="$(printf '%s' "$audit_json" | python3 -c 'import json,sys; data=json.load(sys.stdin); target=sys.argv[1]; print(next(x["id"] for x in data["items"] if x["entityId"]==target))' "$pathway_id")"
operator_status="$(curl --silent --output "$tmp_dir/operator-review.json" --write-out '%{http_code}' --request POST "${API_BASE_URL}/api/admin/audits/${audit_id}/approve" --header "Authorization: Bearer ${operator_token}" --header 'Content-Type: application/json' --data '{"comment":"不应允许"}')"
[[ "$operator_status" == "403" ]]

echo "[5/10] 专家首次驳回并验证通路恢复草稿"
request POST "/api/admin/audits/${audit_id}/reject" "$expert_token" '{"comment":"请补充 DOI 核验说明后重新提交。"}' >/dev/null
rejected_pathway="$(request GET "/api/admin/pathways/${pathway_id}" "$operator_token")"
[[ "$(printf '%s' "$rejected_pathway" | json_value "data['status']")" == "draft" ]]
rejected_audits="$(request GET '/api/admin/audits?status=rejected' "$expert_token")"
printf '%s' "$rejected_audits" | python3 -c 'import json,sys; data=json.load(sys.stdin); target=sys.argv[1]; assert any(x["entityId"]==target and "DOI" in x["comment"] for x in data["items"])' "$pathway_id"
unpublished_status="$(curl --silent --output "$tmp_dir/unpublished.json" --write-out '%{http_code}' "${API_BASE_URL}/api/pathways/${PATHWAY_CODE}")"
[[ "$unpublished_status" == "404" ]]

echo "[6/10] 运营人员修改资料并再次提交审核"
revised_payload="$(python3 -c 'import json,sys; print(json.dumps({"code":sys.argv[1],"name":"乳酸发酵验收通路","category":"发酵代谢","description":"验证从运营录入、驳回修改到项目关联的完整发布链路。","inputCompounds":["丙酮酸","NADH"],"outputCompounds":["乳酸","NAD+"],"externalDatabase":"MetaCyc","externalId":"ANAEROFRUCAT-PWY","sourceUrl":"https://metacyc.org/","evidenceSummary":"已补充 DOI 核验说明：10.0000/fungi.acceptance.demo，仅用于流程验收。","status":"draft"}))' "$PATHWAY_CODE")"
request PUT "/api/admin/pathways/${pathway_id}" "$operator_token" "$revised_payload" >/dev/null
request POST "/api/admin/audits/pathways/${pathway_id}/submit" "$operator_token" '{}' >/dev/null
second_audits="$(request GET '/api/admin/audits?status=pending' "$expert_token")"
second_audit_id="$(printf '%s' "$second_audits" | python3 -c 'import json,sys; data=json.load(sys.stdin); target=sys.argv[1]; print(next(x["id"] for x in data["items"] if x["entityId"]==target))' "$pathway_id")"
[[ "$second_audit_id" != "$audit_id" ]]

echo "[7/10] 专家二次审核通过并发布"
request POST "/api/admin/audits/${second_audit_id}/approve" "$expert_token" '{"comment":"补充内容完整，同意发布。"}' >/dev/null

echo "[8/10] 验证公开通路库可检索已发布数据"
public_pathway="$(request GET "/api/pathways/${PATHWAY_CODE}")"
[[ "$(printf '%s' "$public_pathway" | json_value "data['status']")" == "published" ]]

echo "[9/10] 普通用户创建项目并关联已发布通路"
project_json="$(request POST /api/me/design-projects "$member_token" '{"name":"乳酸项目验收","targetType":"product","targetValue":"L-乳酸","objective":"验证项目与已发布通路的关联流程","chassisSpeciesId":"","notes":"自动验收数据"}')"
project_id="$(printf '%s' "$project_json" | json_value "data['id']")"
request PUT "/api/me/design-projects/${project_id}/pathways" "$member_token" "$(python3 -c 'import json,sys; print(json.dumps({"pathwayId":sys.argv[1],"role":"primary","notes":"端到端验收关联"}))' "$pathway_id")" >/dev/null

echo "[10/10] 核对项目关联结果"
links_json="$(request GET "/api/me/design-projects/${project_id}/pathways" "$member_token")"
printf '%s' "$links_json" | python3 -c 'import json,sys; data=json.load(sys.stdin); target=sys.argv[1]; assert any(x["id"]==target and x["role"]=="primary" and x["status"]=="published" for x in data["items"])' "$pathway_id"

echo "端到端业务验收通过：运营录入 → 专家驳回 → 运营修改 → 二次审核 → 公开发布 → 项目关联。"
echo "验收通路编码：${PATHWAY_CODE}"
