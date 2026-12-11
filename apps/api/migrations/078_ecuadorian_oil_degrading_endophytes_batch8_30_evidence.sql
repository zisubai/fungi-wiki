-- 从 Marín et al. (2018) 继续补充 30 个尚未收录的厄瓜多尔亚马孙原油污染环境内生真菌菌株。
-- 本轮保留论文表 2 的 DCPIP 定性筛选结果；仅 CEQCA-N5102 另有表 3 的 IR 定量结果。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Diaporthe', 'sp. 5',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 5', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Diaporthe passiflorae; ID 97%; QC 99%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 5');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 6',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 6', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Xylaria discolor; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 6');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylariales', 'sp.',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylariales; Xylariales sp.', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Xylariales sp.; ID 90%; QC 84%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylariales; Xylariales sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Valsaceae', 'Cytospora', 'sp. 2',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Valsaceae; Cytospora; Cytospora sp. 2', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Cytospora sp.; ID 100%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Valsaceae; Cytospora; Cytospora sp. 2');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Phomopsis', 'sp. 4',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 4', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Phomopsis asparagi; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 4');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 9',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 9', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Xylaria sp.; ID 99%; QC 99%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 9');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Phomopsis', 'sp. 2',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 2', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Phomopsis sp.; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 2');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Glomerellaceae', 'Colletotrichum', 'sp. 6',
       'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 6', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Colletotrichum sp.; ID 100%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 6');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 10',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 10', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Xylaria sp.; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 10');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporales', 'Pleosporales', 'sp.',
       'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Pleosporales; Pleosporales; Pleosporales sp.', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Pleosporales sp.; ID 94%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Pleosporales; Pleosporales; Pleosporales sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Lophiostomataceae', 'Saccharicola', 'sp. 2',
       'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 2', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Saccharicola sp.; ID 97%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 2');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 3',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 3', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Nemania sp.; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 3');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 8',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 8', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Xylaria plebeja; ID 99%; QC 99%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 8');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Lophiostomataceae', 'Saccharicola', 'sp. 3',
       'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 3', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Saccharicola bicolor; ID 97%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 3');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Diaporthe', 'sp. 1',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 1', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Diaporthe stewartii; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 1');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Diaporthe', 'sp. 6',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 6', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Diaporthe sp.; ID 100%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 6');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Magnaporthales', 'Pyriculariaceae', 'Pyriculariaceae', 'sp.',
       'Fungi; Ascomycota; Sordariomycetes; Magnaporthales; Pyriculariaceae; Pyriculariaceae; Pyriculariaceae sp.', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Pyriculariaceae sp.; ID 91%; QC 99%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Magnaporthales; Pyriculariaceae; Pyriculariaceae; Pyriculariaceae sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 5',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 5', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Xylaria berteri; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 5');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Amphisphaeriales', 'Sporocadaceae', 'Pestalotiopsis', 'sp. 3',
       'Fungi; Ascomycota; Sordariomycetes; Amphisphaeriales; Sporocadaceae; Pestalotiopsis; Pestalotiopsis sp. 3', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Pestalotiopsis sp.; ID 95%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Amphisphaeriales; Sporocadaceae; Pestalotiopsis; Pestalotiopsis sp. 3');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Phomopsis', 'sp. 3',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 3', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Phomopsis sp.; ID 99%; QC 99%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 3');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Glomerellaceae', 'Colletotrichum', 'sp. 5',
       'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 5', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Colletotrichum karstii; ID 100%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 5');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 2',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 2', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Nemania sp.; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 2');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 4',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 4', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Nemania sp.; ID 100%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 4');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Glomerellaceae', 'Colletotrichum', 'sp. 2',
       'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 2', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Colletotrichum lindemuthianum; ID 99%; QC 99%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 2');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 11',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 11', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Xylaria sp.; ID 89%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 11');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Valsaceae', 'Cytospora', 'sp. 3',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Valsaceae; Cytospora; Cytospora sp. 3', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Cytospora sp.; ID 99%; QC 99%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Valsaceae; Cytospora; Cytospora sp. 3');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', '未报告', 'Helminthosphaeriaceae', 'Spadicoides', 'sp.',
       'Fungi; Ascomycota; Sordariomycetes; 未报告; Helminthosphaeriaceae; Spadicoides; Spadicoides sp.', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Spadicoides sp.; ID 92%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; 未报告; Helminthosphaeriaceae; Spadicoides; Spadicoides sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', '未报告', '未报告', 'Sordariomycetes', 'sp.',
       'Fungi; Ascomycota; Sordariomycetes; 未报告; 未报告; Sordariomycetes; Sordariomycetes sp.', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Sordariomycetes sp.; ID 99%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; 未报告; 未报告; Sordariomycetes; Sordariomycetes sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Bionectriaceae', 'Clonostachys', 'sp. 2',
       'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Bionectriaceae; Clonostachys; Clonostachys sp. 2', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Clonostachys sp.; ID 100%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Bionectriaceae; Clonostachys; Clonostachys sp. 2');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'sp.',
       'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus sp.', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070; BLAST Aspergillus esclerotiorum; ID 100%; QC 100%'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus sp.');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'diaporthe-sp-5-ceqca-n4992', 'Diaporthe sp. 5', 'Diaporthe sp. 5（CEQCA-N4992，近缘 BLAST 名 Diaporthe passiflorae）', t.id, 'CEQCA-N4992', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N4992 的 BLAST 结果记录为 Diaporthe passiflorae，身份度 97%、query cover 99%；论文建立分类为 Diaporthe sp. 5。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 5'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-6-ceqca-n5027', 'Xylaria sp. 6', 'Xylaria sp. 6（CEQCA-N5027，近缘 BLAST 名 Xylaria discolor）', t.id, 'CEQCA-N5027', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5027 的 BLAST 结果记录为 Xylaria discolor，身份度 99%、query cover 100%；论文建立分类为 Xylaria sp. 6。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 6'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylariales-sp-ceqca-n5031', 'Xylariales sp.', 'Xylariales sp.（CEQCA-N5031，近缘 BLAST 名 Xylariales sp.）', t.id, 'CEQCA-N5031', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5031 的 BLAST 结果记录为 Xylariales sp.，身份度 90%、query cover 84%；论文建立分类为 Xylariales sp.。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylariales; Xylariales sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'cytospora-sp-2-ceqca-n5033', 'Cytospora sp. 2', 'Cytospora sp. 2（CEQCA-N5033，近缘 BLAST 名 Cytospora sp.）', t.id, 'CEQCA-N5033', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5033 的 BLAST 结果记录为 Cytospora sp.，身份度 100%、query cover 100%；论文建立分类为 Cytospora sp. 2。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Valsaceae; Cytospora; Cytospora sp. 2'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'phomopsis-sp-4-ceqca-n5034', 'Phomopsis sp. 4', 'Phomopsis sp. 4（CEQCA-N5034，近缘 BLAST 名 Phomopsis asparagi）', t.id, 'CEQCA-N5034', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5034 的 BLAST 结果记录为 Phomopsis asparagi，身份度 99%、query cover 100%；论文建立分类为 Phomopsis sp. 4。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 4'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-9-ceqca-n5037', 'Xylaria sp. 9', 'Xylaria sp. 9（CEQCA-N5037，近缘 BLAST 名 Xylaria sp.）', t.id, 'CEQCA-N5037', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5037 的 BLAST 结果记录为 Xylaria sp.，身份度 99%、query cover 99%；论文建立分类为 Xylaria sp. 9。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 9'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'phomopsis-sp-2-ceqca-n5042', 'Phomopsis sp. 2', 'Phomopsis sp. 2（CEQCA-N5042，近缘 BLAST 名 Phomopsis sp.）', t.id, 'CEQCA-N5042', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5042 的 BLAST 结果记录为 Phomopsis sp.，身份度 99%、query cover 100%；论文建立分类为 Phomopsis sp. 2。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 2'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'colletotrichum-sp-6-ceqca-n5044', 'Colletotrichum sp. 6', 'Colletotrichum sp. 6（CEQCA-N5044，近缘 BLAST 名 Colletotrichum sp.）', t.id, 'CEQCA-N5044', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5044 的 BLAST 结果记录为 Colletotrichum sp.，身份度 100%、query cover 100%；论文建立分类为 Colletotrichum sp. 6。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 6'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-10-ceqca-n5045', 'Xylaria sp. 10', 'Xylaria sp. 10（CEQCA-N5045，近缘 BLAST 名 Xylaria sp.）', t.id, 'CEQCA-N5045', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5045 的 BLAST 结果记录为 Xylaria sp.，身份度 99%、query cover 100%；论文建立分类为 Xylaria sp. 10。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 10'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'pleosporales-sp-ceqca-n5049', 'Pleosporales sp.', 'Pleosporales sp.（CEQCA-N5049，近缘 BLAST 名 Pleosporales sp.）', t.id, 'CEQCA-N5049', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5049 的 BLAST 结果记录为 Pleosporales sp.，身份度 94%、query cover 100%；论文建立分类为 Pleosporales sp.。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Pleosporales; Pleosporales; Pleosporales sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'saccharicola-sp-2-ceqca-n5050', 'Saccharicola sp. 2', 'Saccharicola sp. 2（CEQCA-N5050，近缘 BLAST 名 Saccharicola sp.）', t.id, 'CEQCA-N5050', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5050 的 BLAST 结果记录为 Saccharicola sp.，身份度 97%、query cover 100%；论文建立分类为 Saccharicola sp. 2。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 2'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-3-ceqca-n5057', 'Xylaria sp. 3', 'Xylaria sp. 3（CEQCA-N5057，近缘 BLAST 名 Nemania sp.）', t.id, 'CEQCA-N5057', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5057 的 BLAST 结果记录为 Nemania sp.，身份度 99%、query cover 100%；论文建立分类为 Xylaria sp. 3。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 3'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-8-ceqca-n5058', 'Xylaria sp. 8', 'Xylaria sp. 8（CEQCA-N5058，近缘 BLAST 名 Xylaria plebeja）', t.id, 'CEQCA-N5058', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5058 的 BLAST 结果记录为 Xylaria plebeja，身份度 99%、query cover 99%；论文建立分类为 Xylaria sp. 8。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 8'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'saccharicola-sp-3-ceqca-n5074', 'Saccharicola sp. 3', 'Saccharicola sp. 3（CEQCA-N5074，近缘 BLAST 名 Saccharicola bicolor）', t.id, 'CEQCA-N5074', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5074 的 BLAST 结果记录为 Saccharicola bicolor，身份度 97%、query cover 100%；论文建立分类为 Saccharicola sp. 3。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 3'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'diaporthe-sp-1-ceqca-n5077', 'Diaporthe sp. 1', 'Diaporthe sp. 1（CEQCA-N5077，近缘 BLAST 名 Diaporthe stewartii）', t.id, 'CEQCA-N5077', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5077 的 BLAST 结果记录为 Diaporthe stewartii，身份度 99%、query cover 100%；论文建立分类为 Diaporthe sp. 1。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 1'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'diaporthe-sp-6-ceqca-n5081', 'Diaporthe sp. 6', 'Diaporthe sp. 6（CEQCA-N5081，近缘 BLAST 名 Diaporthe sp.）', t.id, 'CEQCA-N5081', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5081 的 BLAST 结果记录为 Diaporthe sp.，身份度 100%、query cover 100%；论文建立分类为 Diaporthe sp. 6。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 6'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'pyriculariaceae-sp-ceqca-n5087', 'Pyriculariaceae sp.', 'Pyriculariaceae sp.（CEQCA-N5087，近缘 BLAST 名 Pyriculariaceae sp.）', t.id, 'CEQCA-N5087', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5087 的 BLAST 结果记录为 Pyriculariaceae sp.，身份度 91%、query cover 99%；论文建立分类为 Pyriculariaceae sp.。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Magnaporthales; Pyriculariaceae; Pyriculariaceae; Pyriculariaceae sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-5-ceqca-n5090', 'Xylaria sp. 5', 'Xylaria sp. 5（CEQCA-N5090，近缘 BLAST 名 Xylaria berteri）', t.id, 'CEQCA-N5090', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5090 的 BLAST 结果记录为 Xylaria berteri，身份度 99%、query cover 100%；论文建立分类为 Xylaria sp. 5。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 5'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'pestalotiopsis-sp-3-ceqca-n5091', 'Pestalotiopsis sp. 3', 'Pestalotiopsis sp. 3（CEQCA-N5091，近缘 BLAST 名 Pestalotiopsis sp.）', t.id, 'CEQCA-N5091', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5091 的 BLAST 结果记录为 Pestalotiopsis sp.，身份度 95%、query cover 100%；论文建立分类为 Pestalotiopsis sp. 3。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Amphisphaeriales; Sporocadaceae; Pestalotiopsis; Pestalotiopsis sp. 3'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'phomopsis-sp-3-ceqca-n5093', 'Phomopsis sp. 3', 'Phomopsis sp. 3（CEQCA-N5093，近缘 BLAST 名 Phomopsis sp.）', t.id, 'CEQCA-N5093', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5093 的 BLAST 结果记录为 Phomopsis sp.，身份度 99%、query cover 99%；论文建立分类为 Phomopsis sp. 3。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 3'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'colletotrichum-sp-5-ceqca-n5094', 'Colletotrichum sp. 5', 'Colletotrichum sp. 5（CEQCA-N5094，近缘 BLAST 名 Colletotrichum karstii）', t.id, 'CEQCA-N5094', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5094 的 BLAST 结果记录为 Colletotrichum karstii，身份度 100%、query cover 100%；论文建立分类为 Colletotrichum sp. 5。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 5'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-2-ceqca-n5097', 'Xylaria sp. 2', 'Xylaria sp. 2（CEQCA-N5097，近缘 BLAST 名 Nemania sp.）', t.id, 'CEQCA-N5097', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5097 的 BLAST 结果记录为 Nemania sp.，身份度 99%、query cover 100%；论文建立分类为 Xylaria sp. 2。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 2'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-4-ceqca-n5101', 'Xylaria sp. 4', 'Xylaria sp. 4（CEQCA-N5101，近缘 BLAST 名 Nemania sp.）', t.id, 'CEQCA-N5101', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5101 的 BLAST 结果记录为 Nemania sp.，身份度 100%、query cover 100%；论文建立分类为 Xylaria sp. 4。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 4'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'colletotrichum-sp-2-ceqca-n5102', 'Colletotrichum sp. 2', 'Colletotrichum sp. 2（CEQCA-N5102，近缘 BLAST 名 Colletotrichum lindemuthianum）', t.id, 'CEQCA-N5102', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5102 的 BLAST 结果记录为 Colletotrichum lindemuthianum，身份度 99%、query cover 99%；论文建立分类为 Colletotrichum sp. 2。在含 1% 原油的 MSM 定性试验中，培养液 6 d 呈完全澄清（+++）。定量培养后 IR 总石油烃去除率为 70.37 ± 2.31%，但论文未给出该条目的 GC 数值。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 2'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-11-ceqca-n5105', 'Xylaria sp. 11', 'Xylaria sp. 11（CEQCA-N5105，近缘 BLAST 名 Xylaria sp.）', t.id, 'CEQCA-N5105', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5105 的 BLAST 结果记录为 Xylaria sp.，身份度 89%、query cover 100%；论文建立分类为 Xylaria sp. 11。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 11'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'cytospora-sp-3-ceqca-n5115', 'Cytospora sp. 3', 'Cytospora sp. 3（CEQCA-N5115，近缘 BLAST 名 Cytospora sp.）', t.id, 'CEQCA-N5115', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5115 的 BLAST 结果记录为 Cytospora sp.，身份度 99%、query cover 99%；论文建立分类为 Cytospora sp. 3。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Valsaceae; Cytospora; Cytospora sp. 3'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'spadicoides-sp-ceqca-n5117', 'Spadicoides sp.', 'Spadicoides sp.（CEQCA-N5117，近缘 BLAST 名 Spadicoides sp.）', t.id, 'CEQCA-N5117', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5117 的 BLAST 结果记录为 Spadicoides sp.，身份度 92%、query cover 100%；论文建立分类为 Spadicoides sp.。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; 未报告; Helminthosphaeriaceae; Spadicoides; Spadicoides sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'sordariomycetes-sp-ceqca-n5122', 'Sordariomycetes sp.', 'Sordariomycetes sp.（CEQCA-N5122，近缘 BLAST 名 Sordariomycetes sp.）', t.id, 'CEQCA-N5122', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5122 的 BLAST 结果记录为 Sordariomycetes sp.，身份度 99%、query cover 100%；论文建立分类为 Sordariomycetes sp.。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 BLAST 近缘名不等于该分离株已完成物种确认。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; 未报告; 未报告; Sordariomycetes; Sordariomycetes sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'clonostachys-sp-2-ceqca-n5011', 'Clonostachys sp. 2', 'Clonostachys sp. 2（CEQCA-N5011，近缘 BLAST 名 Clonostachys sp.）', t.id, 'CEQCA-N5011', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5011 的 BLAST 结果记录为 Clonostachys sp.，身份度 100%、query cover 100%；论文建立分类为 Clonostachys sp. 2。在含 1% 原油的 MSM 定性试验中，培养液 5 d 呈完全澄清（+++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 项目不将其与已收录的 Clonostachys rosea 合并。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Bionectriaceae; Clonostachys; Clonostachys sp. 2'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-sp-ceqca-n5107', 'Aspergillus sp.', 'Aspergillus sp.（CEQCA-N5107，近缘 BLAST 名 Aspergillus esclerotiorum）', t.id, 'CEQCA-N5107', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5107 的 BLAST 结果记录为 Aspergillus esclerotiorum，身份度 100%、query cover 100%；论文建立分类为 Aspergillus sp.。在含 1% 原油的 MSM 定性试验中，培养液 4 d 呈完全澄清（+++）。该菌株未进入论文的 IR/GC 定量名单，项目不补写百分比去除率。 项目不将其与已收录的 Aspergillus flavus 合并。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N4992', 'culture-collection'), ('Diaporthe passiflorae', 'closest-blast-name'), ('Diaporthe sp. 5', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'diaporthe-sp-5-ceqca-n4992' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5027', 'culture-collection'), ('Xylaria discolor', 'closest-blast-name'), ('Xylaria sp. 6', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-6-ceqca-n5027' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5031', 'culture-collection'), ('Xylariales sp.', 'closest-blast-name'), ('Xylariales sp.', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylariales-sp-ceqca-n5031' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5033', 'culture-collection'), ('Cytospora sp.', 'closest-blast-name'), ('Cytospora sp. 2', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'cytospora-sp-2-ceqca-n5033' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5034', 'culture-collection'), ('Phomopsis asparagi', 'closest-blast-name'), ('Phomopsis sp. 4', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'phomopsis-sp-4-ceqca-n5034' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5037', 'culture-collection'), ('Xylaria sp.', 'closest-blast-name'), ('Xylaria sp. 9', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-9-ceqca-n5037' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5042', 'culture-collection'), ('Phomopsis sp.', 'closest-blast-name'), ('Phomopsis sp. 2', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'phomopsis-sp-2-ceqca-n5042' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5044', 'culture-collection'), ('Colletotrichum sp.', 'closest-blast-name'), ('Colletotrichum sp. 6', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'colletotrichum-sp-6-ceqca-n5044' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5045', 'culture-collection'), ('Xylaria sp.', 'closest-blast-name'), ('Xylaria sp. 10', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-10-ceqca-n5045' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5049', 'culture-collection'), ('Pleosporales sp.', 'closest-blast-name'), ('Pleosporales sp.', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'pleosporales-sp-ceqca-n5049' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5050', 'culture-collection'), ('Saccharicola sp.', 'closest-blast-name'), ('Saccharicola sp. 2', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'saccharicola-sp-2-ceqca-n5050' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5057', 'culture-collection'), ('Nemania sp.', 'closest-blast-name'), ('Xylaria sp. 3', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-3-ceqca-n5057' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5058', 'culture-collection'), ('Xylaria plebeja', 'closest-blast-name'), ('Xylaria sp. 8', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-8-ceqca-n5058' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5074', 'culture-collection'), ('Saccharicola bicolor', 'closest-blast-name'), ('Saccharicola sp. 3', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'saccharicola-sp-3-ceqca-n5074' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5077', 'culture-collection'), ('Diaporthe stewartii', 'closest-blast-name'), ('Diaporthe sp. 1', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'diaporthe-sp-1-ceqca-n5077' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5081', 'culture-collection'), ('Diaporthe sp.', 'closest-blast-name'), ('Diaporthe sp. 6', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'diaporthe-sp-6-ceqca-n5081' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5087', 'culture-collection'), ('Pyriculariaceae sp.', 'closest-blast-name'), ('Pyriculariaceae sp.', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'pyriculariaceae-sp-ceqca-n5087' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5090', 'culture-collection'), ('Xylaria berteri', 'closest-blast-name'), ('Xylaria sp. 5', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-5-ceqca-n5090' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5091', 'culture-collection'), ('Pestalotiopsis sp.', 'closest-blast-name'), ('Pestalotiopsis sp. 3', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'pestalotiopsis-sp-3-ceqca-n5091' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5093', 'culture-collection'), ('Phomopsis sp.', 'closest-blast-name'), ('Phomopsis sp. 3', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'phomopsis-sp-3-ceqca-n5093' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5094', 'culture-collection'), ('Colletotrichum karstii', 'closest-blast-name'), ('Colletotrichum sp. 5', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'colletotrichum-sp-5-ceqca-n5094' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5097', 'culture-collection'), ('Nemania sp.', 'closest-blast-name'), ('Xylaria sp. 2', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-2-ceqca-n5097' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5101', 'culture-collection'), ('Nemania sp.', 'closest-blast-name'), ('Xylaria sp. 4', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-4-ceqca-n5101' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5102', 'culture-collection'), ('Colletotrichum lindemuthianum', 'closest-blast-name'), ('Colletotrichum sp. 2', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'colletotrichum-sp-2-ceqca-n5102' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5105', 'culture-collection'), ('Xylaria sp.', 'closest-blast-name'), ('Xylaria sp. 11', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-11-ceqca-n5105' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5115', 'culture-collection'), ('Cytospora sp.', 'closest-blast-name'), ('Cytospora sp. 3', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'cytospora-sp-3-ceqca-n5115' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5117', 'culture-collection'), ('Spadicoides sp.', 'closest-blast-name'), ('Spadicoides sp.', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'spadicoides-sp-ceqca-n5117' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5122', 'culture-collection'), ('Sordariomycetes sp.', 'closest-blast-name'), ('Sordariomycetes sp.', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'sordariomycetes-sp-ceqca-n5122' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5011', 'culture-collection'), ('Clonostachys sp.', 'closest-blast-name'), ('Clonostachys sp. 2', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'clonostachys-sp-2-ceqca-n5011' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5107', 'culture-collection'), ('Aspergillus esclerotiorum', 'closest-blast-name'), ('Aspergillus sp.', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'aspergillus-sp-ceqca-n5107' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N4992 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'diaporthe-sp-5-ceqca-n4992'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5027 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-6-ceqca-n5027'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5031 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylariales-sp-ceqca-n5031'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5033 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'cytospora-sp-2-ceqca-n5033'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5034 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'phomopsis-sp-4-ceqca-n5034'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5037 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-9-ceqca-n5037'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5042 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'phomopsis-sp-2-ceqca-n5042'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5044 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'colletotrichum-sp-6-ceqca-n5044'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5045 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-10-ceqca-n5045'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5049 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'pleosporales-sp-ceqca-n5049'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5050 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'saccharicola-sp-2-ceqca-n5050'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5057 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-3-ceqca-n5057'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5058 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-8-ceqca-n5058'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5074 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'saccharicola-sp-3-ceqca-n5074'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5077 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'diaporthe-sp-1-ceqca-n5077'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5081 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'diaporthe-sp-6-ceqca-n5081'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5087 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'pyriculariaceae-sp-ceqca-n5087'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5090 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-5-ceqca-n5090'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5091 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'pestalotiopsis-sp-3-ceqca-n5091'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5093 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'phomopsis-sp-3-ceqca-n5093'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5094 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'colletotrichum-sp-5-ceqca-n5094'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5097 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-2-ceqca-n5097'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5101 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-4-ceqca-n5101'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5102 在 1% 原油 MSM 定性试验 6 d 完全澄清（+++），并报告 IR 总石油烃去除率 70.37 ± 2.31%；论文未给出该条目的 GC 数值。', 'high', 'DCPIP 定性筛选；6 d 观察窗口；三重复培养；表 3 IR 定量', '原油污染环境的真菌生物修复初筛', 88
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'colletotrichum-sp-2-ceqca-n5102'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5105 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-11-ceqca-n5105'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5115 在 1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'cytospora-sp-3-ceqca-n5115'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5117 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'spadicoides-sp-ceqca-n5117'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5122 在 1% 原油 MSM 定性试验 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'sordariomycetes-sp-ceqca-n5122'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5011 在 1% 原油 MSM 定性试验 5 d 呈完全澄清（+++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'high', 'DCPIP 定性筛选；5 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 88
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'clonostachys-sp-2-ceqca-n5011'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5107 在 1% 原油 MSM 定性试验 4 d 呈完全澄清（+++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'high', 'DCPIP 定性筛选；4 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 88
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'aspergillus-sp-ceqca-n5107'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP', 23, 23, '好氧；180 rpm 连续振荡', '定性观察 4–10 d；个别菌株另有 30 d 定量', '叶和茎表面消毒后分别在 WA/PDA 或 MEA 上分离；纯化菌株在 PDA 上培养 7 d，取 3 个 1 cm² 菌落琼脂块接入 50 mL MSM。定性试验在室温、180 rpm 下培养并记录颜色澄清程度，所有试验三重复；本批只有 CEQCA-N5102 另有 IR 定量记录。'
FROM species s WHERE s.slug IN ('diaporthe-sp-5-ceqca-n4992', 'xylaria-sp-6-ceqca-n5027', 'xylariales-sp-ceqca-n5031', 'cytospora-sp-2-ceqca-n5033', 'phomopsis-sp-4-ceqca-n5034', 'xylaria-sp-9-ceqca-n5037', 'phomopsis-sp-2-ceqca-n5042', 'colletotrichum-sp-6-ceqca-n5044', 'xylaria-sp-10-ceqca-n5045', 'pleosporales-sp-ceqca-n5049', 'saccharicola-sp-2-ceqca-n5050', 'xylaria-sp-3-ceqca-n5057', 'xylaria-sp-8-ceqca-n5058', 'saccharicola-sp-3-ceqca-n5074', 'diaporthe-sp-1-ceqca-n5077', 'diaporthe-sp-6-ceqca-n5081', 'pyriculariaceae-sp-ceqca-n5087', 'xylaria-sp-5-ceqca-n5090', 'pestalotiopsis-sp-3-ceqca-n5091', 'phomopsis-sp-3-ceqca-n5093', 'colletotrichum-sp-5-ceqca-n5094', 'xylaria-sp-2-ceqca-n5097', 'xylaria-sp-4-ceqca-n5101', 'colletotrichum-sp-2-ceqca-n5102', 'xylaria-sp-11-ceqca-n5105', 'cytospora-sp-3-ceqca-n5115', 'spadicoides-sp-ceqca-n5117', 'sordariomycetes-sp-ceqca-n5122', 'clonostachys-sp-2-ceqca-n5011', 'aspergillus-sp-ceqca-n5107') AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Diaporthe；论文建立分类为 Diaporthe sp. 5，BLAST 最接近 Diaporthe passiflorae。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N4992 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Diaporthe 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'diaporthe-sp-5-ceqca-n4992'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 6，BLAST 最接近 Xylaria discolor。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5027 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-6-ceqca-n5027'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylariales；论文建立分类为 Xylariales sp.，BLAST 最接近 Xylariales sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5031 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylariales 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylariales-sp-ceqca-n5031'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Valsaceae、Cytospora；论文建立分类为 Cytospora sp. 2，BLAST 最接近 Cytospora sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5033 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Cytospora 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'cytospora-sp-2-ceqca-n5033'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Phomopsis；论文建立分类为 Phomopsis sp. 4，BLAST 最接近 Phomopsis asparagi。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5034 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Phomopsis 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'phomopsis-sp-4-ceqca-n5034'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 9，BLAST 最接近 Xylaria sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5037 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-9-ceqca-n5037'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Phomopsis；论文建立分类为 Phomopsis sp. 2，BLAST 最接近 Phomopsis sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5042 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Phomopsis 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'phomopsis-sp-2-ceqca-n5042'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Glomerellales、Glomerellaceae、Colletotrichum；论文建立分类为 Colletotrichum sp. 6，BLAST 最接近 Colletotrichum sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5044 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Colletotrichum 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'colletotrichum-sp-6-ceqca-n5044'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 10，BLAST 最接近 Xylaria sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5045 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-10-ceqca-n5045'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Dothideomycetes、Pleosporales、Pleosporales、Pleosporales；论文建立分类为 Pleosporales sp.，BLAST 最接近 Pleosporales sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5049 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Pleosporales 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'pleosporales-sp-ceqca-n5049'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Dothideomycetes、Pleosporales、Lophiostomataceae、Saccharicola；论文建立分类为 Saccharicola sp. 2，BLAST 最接近 Saccharicola sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5050 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Saccharicola 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'saccharicola-sp-2-ceqca-n5050'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 3，BLAST 最接近 Nemania sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5057 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-3-ceqca-n5057'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 8，BLAST 最接近 Xylaria plebeja。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5058 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-8-ceqca-n5058'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Dothideomycetes、Pleosporales、Lophiostomataceae、Saccharicola；论文建立分类为 Saccharicola sp. 3，BLAST 最接近 Saccharicola bicolor。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5074 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Saccharicola 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'saccharicola-sp-3-ceqca-n5074'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Diaporthe；论文建立分类为 Diaporthe sp. 1，BLAST 最接近 Diaporthe stewartii。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5077 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Diaporthe 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'diaporthe-sp-1-ceqca-n5077'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Diaporthe；论文建立分类为 Diaporthe sp. 6，BLAST 最接近 Diaporthe sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5081 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Diaporthe 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'diaporthe-sp-6-ceqca-n5081'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Magnaporthales、Pyriculariaceae、Pyriculariaceae；论文建立分类为 Pyriculariaceae sp.，BLAST 最接近 Pyriculariaceae sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5087 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Pyriculariaceae 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'pyriculariaceae-sp-ceqca-n5087'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 5，BLAST 最接近 Xylaria berteri。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5090 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-5-ceqca-n5090'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Amphisphaeriales、Sporocadaceae、Pestalotiopsis；论文建立分类为 Pestalotiopsis sp. 3，BLAST 最接近 Pestalotiopsis sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5091 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Pestalotiopsis 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'pestalotiopsis-sp-3-ceqca-n5091'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Phomopsis；论文建立分类为 Phomopsis sp. 3，BLAST 最接近 Phomopsis sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5093 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Phomopsis 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'phomopsis-sp-3-ceqca-n5093'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Glomerellales、Glomerellaceae、Colletotrichum；论文建立分类为 Colletotrichum sp. 5，BLAST 最接近 Colletotrichum karstii。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5094 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Colletotrichum 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'colletotrichum-sp-5-ceqca-n5094'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 2，BLAST 最接近 Nemania sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5097 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-2-ceqca-n5097'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 4，BLAST 最接近 Nemania sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5101 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-4-ceqca-n5101'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Glomerellales、Glomerellaceae、Colletotrichum；论文建立分类为 Colletotrichum sp. 2，BLAST 最接近 Colletotrichum lindemuthianum。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5102 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 6 d 完全澄清（+++）；IR 总石油烃去除率 70.37 ± 2.31%；论文未给出该条目的 GC 数值。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Colletotrichum 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；IR 结果属于特定体外培养条件，不能直接外推现场修复。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'colletotrichum-sp-2-ceqca-n5102'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 11，BLAST 最接近 Xylaria sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5105 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Xylaria 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-11-ceqca-n5105'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Valsaceae、Cytospora；论文建立分类为 Cytospora sp. 3，BLAST 最接近 Cytospora sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5115 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Cytospora 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'cytospora-sp-3-ceqca-n5115'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、未报告、Helminthosphaeriaceae、Spadicoides；论文建立分类为 Spadicoides sp.，BLAST 最接近 Spadicoides sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5117 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Spadicoides 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'spadicoides-sp-ceqca-n5117'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、未报告、未报告、Sordariomycetes；论文建立分类为 Sordariomycetes sp.，BLAST 最接近 Sordariomycetes sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5122 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Sordariomycetes 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'sordariomycetes-sp-ceqca-n5122'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Hypocreales、Bionectriaceae、Clonostachys；论文建立分类为 Clonostachys sp. 2，BLAST 最接近 Clonostachys sp.。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5011 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 5 d 完全澄清（+++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Clonostachys 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。不与项目已有 C. rosea 合并。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'clonostachys-sp-2-ceqca-n5011'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文建立分类为 Aspergillus sp.，BLAST 最接近 Aspergillus esclerotiorum。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5107 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 4 d 完全澄清（+++）；未报告该菌株 IR/GC 定量去除率。', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '适用于 Aspergillus 内生真菌原油降解初筛和后续定量验证。', 'BLAST 近缘名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价。不与项目已有 A. flavus 合并。 条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'aspergillus-sp-ceqca-n5107'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N4992；BLAST 为 Diaporthe passiflorae（97% identity、99% query cover），论文建立分类为 Diaporthe sp. 5。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'diaporthe-sp-5-ceqca-n4992' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5027；BLAST 为 Xylaria discolor（99% identity、100% query cover），论文建立分类为 Xylaria sp. 6。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-6-ceqca-n5027' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5031；BLAST 为 Xylariales sp.（90% identity、84% query cover），论文建立分类为 Xylariales sp.。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylariales-sp-ceqca-n5031' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5033；BLAST 为 Cytospora sp.（100% identity、100% query cover），论文建立分类为 Cytospora sp. 2。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'cytospora-sp-2-ceqca-n5033' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5034；BLAST 为 Phomopsis asparagi（99% identity、100% query cover），论文建立分类为 Phomopsis sp. 4。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'phomopsis-sp-4-ceqca-n5034' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5037；BLAST 为 Xylaria sp.（99% identity、99% query cover），论文建立分类为 Xylaria sp. 9。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-9-ceqca-n5037' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5042；BLAST 为 Phomopsis sp.（99% identity、100% query cover），论文建立分类为 Phomopsis sp. 2。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'phomopsis-sp-2-ceqca-n5042' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5044；BLAST 为 Colletotrichum sp.（100% identity、100% query cover），论文建立分类为 Colletotrichum sp. 6。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'colletotrichum-sp-6-ceqca-n5044' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5045；BLAST 为 Xylaria sp.（99% identity、100% query cover），论文建立分类为 Xylaria sp. 10。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-10-ceqca-n5045' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5049；BLAST 为 Pleosporales sp.（94% identity、100% query cover），论文建立分类为 Pleosporales sp.。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'pleosporales-sp-ceqca-n5049' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5050；BLAST 为 Saccharicola sp.（97% identity、100% query cover），论文建立分类为 Saccharicola sp. 2。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'saccharicola-sp-2-ceqca-n5050' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5057；BLAST 为 Nemania sp.（99% identity、100% query cover），论文建立分类为 Xylaria sp. 3。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-3-ceqca-n5057' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5058；BLAST 为 Xylaria plebeja（99% identity、99% query cover），论文建立分类为 Xylaria sp. 8。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-8-ceqca-n5058' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5074；BLAST 为 Saccharicola bicolor（97% identity、100% query cover），论文建立分类为 Saccharicola sp. 3。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'saccharicola-sp-3-ceqca-n5074' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5077；BLAST 为 Diaporthe stewartii（99% identity、100% query cover），论文建立分类为 Diaporthe sp. 1。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'diaporthe-sp-1-ceqca-n5077' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5081；BLAST 为 Diaporthe sp.（100% identity、100% query cover），论文建立分类为 Diaporthe sp. 6。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'diaporthe-sp-6-ceqca-n5081' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5087；BLAST 为 Pyriculariaceae sp.（91% identity、99% query cover），论文建立分类为 Pyriculariaceae sp.。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'pyriculariaceae-sp-ceqca-n5087' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5090；BLAST 为 Xylaria berteri（99% identity、100% query cover），论文建立分类为 Xylaria sp. 5。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-5-ceqca-n5090' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5091；BLAST 为 Pestalotiopsis sp.（95% identity、100% query cover），论文建立分类为 Pestalotiopsis sp. 3。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'pestalotiopsis-sp-3-ceqca-n5091' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5093；BLAST 为 Phomopsis sp.（99% identity、99% query cover），论文建立分类为 Phomopsis sp. 3。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'phomopsis-sp-3-ceqca-n5093' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5094；BLAST 为 Colletotrichum karstii（100% identity、100% query cover），论文建立分类为 Colletotrichum sp. 5。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'colletotrichum-sp-5-ceqca-n5094' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5097；BLAST 为 Nemania sp.（99% identity、100% query cover），论文建立分类为 Xylaria sp. 2。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-2-ceqca-n5097' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5101；BLAST 为 Nemania sp.（100% identity、100% query cover），论文建立分类为 Xylaria sp. 4。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-4-ceqca-n5101' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5102；BLAST 为 Colletotrichum lindemuthianum（99% identity、99% query cover），论文建立分类为 Colletotrichum sp. 2。1% 原油 MSM 定性试验 6 d 呈完全澄清（+++），并报告 IR 总石油烃去除率 70.37 ± 2.31%，未报告该条目的 GC 数值。', 'high', 88
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'colletotrichum-sp-2-ceqca-n5102' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5105；BLAST 为 Xylaria sp.（89% identity、100% query cover），论文建立分类为 Xylaria sp. 11。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-11-ceqca-n5105' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5115；BLAST 为 Cytospora sp.（99% identity、99% query cover），论文建立分类为 Cytospora sp. 3。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未进入 IR/GC 定量名单。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'cytospora-sp-3-ceqca-n5115' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5117；BLAST 为 Spadicoides sp.（92% identity、100% query cover），论文建立分类为 Spadicoides sp.。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'spadicoides-sp-ceqca-n5117' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5122；BLAST 为 Sordariomycetes sp.（99% identity、100% query cover），论文建立分类为 Sordariomycetes sp.。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未进入 IR/GC 定量名单。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'sordariomycetes-sp-ceqca-n5122' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5011；BLAST 为 Clonostachys sp.（100% identity、100% query cover），论文建立分类为 Clonostachys sp. 2。1% 原油 MSM 定性试验 5 d 呈完全澄清（+++），未进入 IR/GC 定量名单。', 'high', 88
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'clonostachys-sp-2-ceqca-n5011' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5107；BLAST 为 Aspergillus esclerotiorum（100% identity、100% query cover），论文建立分类为 Aspergillus sp.。1% 原油 MSM 定性试验 4 d 呈完全澄清（+++），未进入 IR/GC 定量名单。', 'high', 88
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'aspergillus-sp-ceqca-n5107' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = s.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'diaporthe-sp-5-ceqca-n4992' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-6-ceqca-n5027' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylariales-sp-ceqca-n5031' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'cytospora-sp-2-ceqca-n5033' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'phomopsis-sp-4-ceqca-n5034' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-9-ceqca-n5037' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'phomopsis-sp-2-ceqca-n5042' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'colletotrichum-sp-6-ceqca-n5044' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-10-ceqca-n5045' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'pleosporales-sp-ceqca-n5049' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'saccharicola-sp-2-ceqca-n5050' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-3-ceqca-n5057' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-8-ceqca-n5058' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'saccharicola-sp-3-ceqca-n5074' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'diaporthe-sp-1-ceqca-n5077' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'diaporthe-sp-6-ceqca-n5081' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'pyriculariaceae-sp-ceqca-n5087' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-5-ceqca-n5090' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'pestalotiopsis-sp-3-ceqca-n5091' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'phomopsis-sp-3-ceqca-n5093' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'colletotrichum-sp-5-ceqca-n5094' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-2-ceqca-n5097' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-4-ceqca-n5101' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 6 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 6 d 完全澄清（+++）；另有 IR 70.37 ± 2.31%，未报告该条目的 GC 数值。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'colletotrichum-sp-2-ceqca-n5102' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'xylaria-sp-11-ceqca-n5105' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'cytospora-sp-3-ceqca-n5115' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'spadicoides-sp-ceqca-n5117' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'sordariomycetes-sp-ceqca-n5122' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 5 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 5 d 完全澄清（+++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'clonostachys-sp-2-ceqca-n5011' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为未经验证的物种或现场去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 4 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', '定性试验 4 d 完全澄清（+++）；未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug = 'aspergillus-sp-ceqca-n5107' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

COMMIT;

