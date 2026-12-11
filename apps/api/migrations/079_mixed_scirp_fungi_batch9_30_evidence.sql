-- 继续补充30个未重复真菌条目：2个厄瓜多尔CEQCA菌株、13个尼日利亚果蔬腐败真菌、7个大加那利岛海岸真菌、8个南非玉米曲霉。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order) VALUES ('食品安全风险', 'food-safety-risk', '与粮食或饲料真菌污染、真菌毒素或相关食品安全监测有关；不等同于每个菌株均产毒。', 29) ON CONFLICT (code) DO NOTHING;

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables', 'Iniekong P. Udoh; Clara I. Eleazar; Bryan O. Ogeneh; Martin E. Ohanu', 'Advances in Microbiology', 2015, '10.4236/aim.2015.54027', 'https://scirp.org/journal/paperinformation?paperid=55947', '研究调查尼日利亚 Enugu 州水果和蔬菜采后腐败相关真菌，并报告分离、形态鉴定和致病性试验。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2015.54027'));

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health', 'Marina Carrasco-Acosta; Pilar Garcia-Jimenez', 'Advances in Microbiology', 2024, '10.4236/aim.2024.146022', 'https://scirp.org/journal/paperinformation?paperid=133768', '研究从西班牙大加那利岛海岸海滩沙和岸线植物中分离并鉴定可培养真菌，重点关注临床相关真菌。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2024.146022'));

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa', 'N. Q. Nji; A. M. Christianah; A. C. Njie; M. Mulunda', 'Advances in Microbiology', 2022, '10.4236/aim.2022.123011', 'https://doi.org/10.4236/aim.2022.123011', '研究南非西部和东部玉米样品中曲霉的多样性、分布和真菌毒素相关指标。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2022.123011'));

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Bionectriaceae', 'Clonostachys', 'sp. 1', 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Bionectriaceae; Clonostachys; Clonostachys sp. 1', 'Total Petroleum Hydrocarbon Degradation by Endophytic Fungi from the Ecuadorian Amazon; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Bionectriaceae; Clonostachys; Clonostachys sp. 1');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'clonostachys-sp-1-ceqca-n5007', 'Clonostachys sp. 1', 'undefined（论文分离/环境记录）', t.id, 'CEQCA-N5007', 'fungi', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE, 'Marín 等（2018）将 CEQCA-N5007 建立为 Clonostachys sp. 1，BLAST 为 Clonostachys rosea（ID 100%、QC 100%）；1% 原油 MSM + DCPIP 定性试验 7 d 完全澄清（+++）。IR 总石油烃去除率为 31.46 ± 0.01%，未报告该条目的 GC 数值。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Bionectriaceae; Clonostachys; Clonostachys sp. 1'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Penicillium', 'sp.', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium sp.', 'Total Petroleum Hydrocarbon Degradation by Endophytic Fungi from the Ecuadorian Amazon; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium sp.');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'penicillium-sp-ceqca-n5120', 'Penicillium sp.', 'undefined（论文分离/环境记录）', t.id, 'CEQCA-N5120', 'fungi', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE, 'Marín 等（2018）将 CEQCA-N5120 建立为 Penicillium sp.，BLAST 为 Penicillium chrysogenum（ID 100%、QC 100%）；1% 原油 MSM + DCPIP 定性试验 10 d 部分澄清（+）。论文未报告该菌株的 IR/GC 百分比。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Mucoraceae', 'Mucor', 'indicus', 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor indicus', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor indicus');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'mucor-indicus', 'Mucor indicus', 'Mucor indicus（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Mucor indicus；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor indicus'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Mucoraceae', 'Mucor', 'amphibiorum', 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor amphibiorum', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor amphibiorum');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'mucor-amphibiorum', 'Mucor amphibiorum', 'Mucor amphibiorum（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Mucor amphibiorum；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor amphibiorum'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Mucoraceae', 'Mucor', 'racemosus', 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor racemosus', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor racemosus');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'mucor-racemosus', 'Mucor racemosus', 'Mucor racemosus（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Mucor racemosus；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor racemosus'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Mucoraceae', 'Mucor', 'hiemalis', 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor hiemalis', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor hiemalis');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'mucor-hiemalis', 'Mucor hiemalis', 'Mucor hiemalis（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Mucor hiemalis；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Mucoraceae; Mucor; Mucor hiemalis'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Rhizopodaceae', 'Rhizopus', 'stolonifer', 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus stolonifer', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus stolonifer');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'rhizopus-stolonifer', 'Rhizopus stolonifer', 'Rhizopus stolonifer（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Rhizopus stolonifer；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus stolonifer'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Rhizopodaceae', 'Rhizopus', 'nigricans', 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus nigricans', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus nigricans');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'rhizopus-nigricans', 'Rhizopus nigricans', 'Rhizopus nigricans（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Rhizopus nigricans；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus nigricans'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Rhizopodaceae', 'Rhizopus', 'nigra', 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus nigra', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus nigra');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'rhizopus-nigra', 'Rhizopus nigra', 'Rhizopus nigra（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Rhizopus nigra；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Mucoromycota; Mucoromycetes; Mucorales; Rhizopodaceae; Rhizopus; Rhizopus nigra'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Penicillium', 'oxalicum', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium oxalicum', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium oxalicum');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'penicillium-oxalicum', 'Penicillium oxalicum', 'Penicillium oxalicum（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Penicillium oxalicum；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium oxalicum'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Nectriaceae', 'Fusarium', 'acuminatum', 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium acuminatum', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium acuminatum');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'fusarium-acuminatum', 'Fusarium acuminatum', 'Fusarium acuminatum（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Fusarium acuminatum；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium acuminatum'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Nectriaceae', 'Fusarium', 'equiseti', 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium equiseti', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium equiseti');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'fusarium-equiseti', 'Fusarium equiseti', 'Fusarium equiseti（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Fusarium equiseti；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium equiseti'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Nectriaceae', 'Fusarium', 'moniliforme', 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium moniliforme', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium moniliforme');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'fusarium-moniliforme', 'Fusarium moniliforme', 'Fusarium moniliforme（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Fusarium moniliforme；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium moniliforme'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Nectriaceae', 'Fusarium', 'dimerum', 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium dimerum', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium dimerum');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'fusarium-dimerum', 'Fusarium dimerum', 'Fusarium dimerum（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Fusarium dimerum；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Nectriaceae; Fusarium; Fusarium dimerum'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Penicillium', 'digitatum', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium digitatum', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium digitatum');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'penicillium-digitatum', 'Penicillium digitatum', 'Penicillium digitatum（论文分离/环境记录）', t.id, NULL, 'fungi', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '植物病原风险，待安全审核', FALSE, 'Udoh 等（2015）从尼日利亚 Enugu 州腐败水果和蔬菜组织中分离并鉴定 Penicillium digitatum；论文将其列为采后腐败相关真菌，并报告所有分离真菌在相应水果或蔬菜上具有致病性试验结果。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium digitatum'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'terreus', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus terreus', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus terreus');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-terreus-coastal', 'Aspergillus terreus', 'Aspergillus terreus（论文分离/环境记录）', t.id, NULL, 'fungi', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '临床真菌风险，待安全审核', FALSE, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸海滩沙或岸线植物中分离并鉴定 Aspergillus terreus；该研究将其纳入海岸环境真菌群落或临床相关真菌监测框架。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus terreus'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Dothideomycetes', 'Dothideales', 'Aureobasidiaceae', 'Aureobasidium', 'pullulans', 'Fungi; Ascomycota; Dothideomycetes; Dothideales; Aureobasidiaceae; Aureobasidium; Aureobasidium pullulans', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Dothideales; Aureobasidiaceae; Aureobasidium; Aureobasidium pullulans');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aureobasidium-pullulans-coastal', 'Aureobasidium pullulans', 'Aureobasidium pullulans（论文分离/环境记录）', t.id, NULL, 'fungi', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '临床真菌风险，待安全审核', FALSE, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸海滩沙或岸线植物中分离并鉴定 Aureobasidium pullulans；该研究将其纳入海岸环境真菌群落或临床相关真菌监测框架。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Dothideales; Aureobasidiaceae; Aureobasidium; Aureobasidium pullulans'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Basidiomycota', 'Tremellomycetes', 'Tremellales', 'Cryptococcaceae', 'Cryptococcus', 'neoformans/gattii species complex', 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Cryptococcus; Cryptococcus neoformans/gattii species complex', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Cryptococcus; Cryptococcus neoformans/gattii species complex');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'cryptococcus-neoformans-gattii-species-complex-coastal', 'Cryptococcus neoformans/gattii species complex', 'Cryptococcus neoformans/gattii species complex（论文分离/环境记录）', t.id, NULL, 'fungi', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '临床真菌风险，待安全审核', FALSE, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸海滩沙或岸线植物中分离并鉴定 Cryptococcus neoformans/gattii species complex；该研究将其纳入海岸环境真菌群落或临床相关真菌监测框架。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Cryptococcus; Cryptococcus neoformans/gattii species complex'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Basidiomycota', 'Tremellomycetes', 'Tremellales', 'Cryptococcaceae', 'Naganishia', 'albida', 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Naganishia; Naganishia albida', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Naganishia; Naganishia albida');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'naganishia-albida-coastal', 'Naganishia albida', 'Naganishia albida（论文分离/环境记录）', t.id, NULL, 'fungi', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '临床真菌风险，待安全审核', FALSE, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸海滩沙或岸线植物中分离并鉴定 Naganishia albida；该研究将其纳入海岸环境真菌群落或临床相关真菌监测框架。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Naganishia; Naganishia albida'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Basidiomycota', 'Tremellomycetes', 'Tremellales', 'Cryptococcaceae', 'Naganishia', 'globosa', 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Naganishia; Naganishia globosa', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Naganishia; Naganishia globosa');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'naganishia-globosa-coastal', 'Naganishia globosa', 'Naganishia globosa（论文分离/环境记录）', t.id, NULL, 'fungi', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '临床真菌风险，待安全审核', FALSE, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸海滩沙或岸线植物中分离并鉴定 Naganishia globosa；该研究将其纳入海岸环境真菌群落或临床相关真菌监测框架。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Naganishia; Naganishia globosa'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Basidiomycota', 'Tremellomycetes', 'Tremellales', 'Cryptococcaceae', 'Papiliotrema', 'flavescens', 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Papiliotrema; Papiliotrema flavescens', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Papiliotrema; Papiliotrema flavescens');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'papiliotrema-flavescens-coastal', 'Papiliotrema flavescens', 'Papiliotrema flavescens（论文分离/环境记录）', t.id, NULL, 'fungi', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '临床真菌风险，待安全审核', FALSE, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸海滩沙或岸线植物中分离并鉴定 Papiliotrema flavescens；该研究将其纳入海岸环境真菌群落或临床相关真菌监测框架。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Papiliotrema; Papiliotrema flavescens'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Debaryomycetaceae', 'Candida', 'tropicalis', 'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Debaryomycetaceae; Candida; Candida tropicalis', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Debaryomycetaceae; Candida; Candida tropicalis');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'candida-tropicalis-coastal', 'Candida tropicalis', 'Candida tropicalis（论文分离/环境记录）', t.id, NULL, 'fungi', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '临床真菌风险，待安全审核', FALSE, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸海滩沙或岸线植物中分离并鉴定 Candida tropicalis；该研究将其纳入海岸环境真菌群落或临床相关真菌监测框架。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Debaryomycetaceae; Candida; Candida tropicalis'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'parasiticus', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus parasiticus', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus parasiticus');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-parasiticus-maize', 'Aspergillus parasiticus', 'Aspergillus parasiticus（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus parasiticus；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus parasiticus'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'brasiliensis', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus brasiliensis', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus brasiliensis');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-brasiliensis-maize', 'Aspergillus brasiliensis', 'Aspergillus brasiliensis（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus brasiliensis；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus brasiliensis'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'luchuensis', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus luchuensis', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus luchuensis');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-luchuensis-maize', 'Aspergillus luchuensis', 'Aspergillus luchuensis（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus luchuensis；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus luchuensis'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'awamori', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus awamori', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus awamori');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-awamori-maize', 'Aspergillus awamori', 'Aspergillus awamori（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus awamori；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus awamori'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'insuetus', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus insuetus', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus insuetus');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-insuetus-maize', 'Aspergillus insuetus', 'Aspergillus insuetus（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus insuetus；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus insuetus'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'aff. ustus', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus aff. ustus', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus aff. ustus');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-aff-ustus-maize', 'Aspergillus aff. ustus', 'Aspergillus aff. ustus（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus aff. ustus；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus aff. ustus'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'ustus', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus ustus', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus ustus');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-ustus-maize', 'Aspergillus ustus', 'Aspergillus ustus（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus ustus；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus ustus'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'welwitschiae', 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus welwitschiae', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus welwitschiae');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'aspergillus-welwitschiae-maize', 'Aspergillus welwitschiae', 'Aspergillus welwitschiae（论文分离/环境记录）', t.id, NULL, 'fungi', '南非西部和东部地区采集的玉米样品', '食品安全风险，待安全审核', FALSE, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus welwitschiae；论文同时调查曲霉分布及真菌毒素相关指标，不表示该物种的每个菌株均产毒。', 'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus welwitschiae'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Total Petroleum Hydrocarbon Degradation by Endophytic Fungi from the Ecuadorian Amazon; DOI: 10.4236/aim.2018.812070' FROM species sp CROSS JOIN (VALUES ('Clonostachys sp. 1', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'clonostachys-sp-1-ceqca-n5007' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Total Petroleum Hydrocarbon Degradation by Endophytic Fungi from the Ecuadorian Amazon; DOI: 10.4236/aim.2018.812070' FROM species sp CROSS JOIN (VALUES ('Penicillium sp.', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'penicillium-sp-ceqca-n5120' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Mucor indicus', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'mucor-indicus' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Mucor amphibiorum', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'mucor-amphibiorum' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Mucor racemosus', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'mucor-racemosus' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Mucor hiemalis', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'mucor-hiemalis' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Rhizopus stolonifer', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'rhizopus-stolonifer' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Rhizopus nigricans', 'paper-established-name'), ('Rhizopus nigrican', 'paper-spelling')) AS v(alias_name, alias_type) WHERE sp.slug = 'rhizopus-nigricans' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Rhizopus nigra', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'rhizopus-nigra' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Penicillium oxalicum', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'penicillium-oxalicum' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Fusarium acuminatum', 'paper-established-name'), ('Fusarium accuminatum', 'paper-spelling')) AS v(alias_name, alias_type) WHERE sp.slug = 'fusarium-acuminatum' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Fusarium equiseti', 'paper-established-name'), ('Fusarium eqiuseti', 'paper-spelling')) AS v(alias_name, alias_type) WHERE sp.slug = 'fusarium-equiseti' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Fusarium moniliforme', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'fusarium-moniliforme' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Fusarium dimerum', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'fusarium-dimerum' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp CROSS JOIN (VALUES ('Penicillium digitatum', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'penicillium-digitatum' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp CROSS JOIN (VALUES ('Aspergillus terreus', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-terreus-coastal' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp CROSS JOIN (VALUES ('Aureobasidium pullulans', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aureobasidium-pullulans-coastal' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp CROSS JOIN (VALUES ('Cryptococcus neoformans/gattii species complex', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'cryptococcus-neoformans-gattii-species-complex-coastal' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp CROSS JOIN (VALUES ('Naganishia albida', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'naganishia-albida-coastal' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp CROSS JOIN (VALUES ('Naganishia globosa', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'naganishia-globosa-coastal' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp CROSS JOIN (VALUES ('Papiliotrema flavescens', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'papiliotrema-flavescens-coastal' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp CROSS JOIN (VALUES ('Candida tropicalis', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'candida-tropicalis-coastal' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus parasiticus', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-parasiticus-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus brasiliensis', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-brasiliensis-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus luchuensis', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-luchuensis-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus awamori', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-awamori-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus insuetus', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-insuetus-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus aff. ustus', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-aff-ustus-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus ustus', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-ustus-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT sp.id, v.alias_name, v.alias_type, 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp CROSS JOIN (VALUES ('Aspergillus welwitschiae', 'paper-established-name')) AS v(alias_name, alias_type) WHERE sp.slug = 'aspergillus-welwitschiae-maize' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = sp.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, 'CEQCA-CEQCA-N5007：定性试验 7 d 完全澄清（+++）；IR 31.46 ± 0.01%', 'medium', 'DCPIP 定性筛选；ITS/BLAST；7 d', '原油污染环境生物修复初筛', 82
FROM species sp JOIN function_tags ft ON ft.code = 'biodegradation' WHERE sp.slug = 'clonostachys-sp-1-ceqca-n5007'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, 'CEQCA-CEQCA-N5120：定性试验 10 d 部分澄清（+）；无 IR/GC 百分比', 'low', 'DCPIP 定性筛选；ITS/BLAST；10 d', '原油污染环境生物修复初筛', 68
FROM species sp JOIN function_tags ft ON ft.code = 'biodegradation' WHERE sp.slug = 'penicillium-sp-ceqca-n5120'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'mucor-indicus'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'mucor-amphibiorum'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'mucor-racemosus'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'mucor-hiemalis'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'rhizopus-stolonifer'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'rhizopus-nigricans'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'rhizopus-nigra'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'penicillium-oxalicum'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'fusarium-acuminatum'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'fusarium-equiseti'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'fusarium-moniliforme'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'fusarium-dimerum'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文报告该菌参与相应水果或蔬菜采后腐败，并在致病性试验中被记录为致病分离株。', 'medium', '培养分离、形态鉴定和致病性试验', '水果蔬菜采后病害与腐败监测', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' WHERE sp.slug = 'penicillium-digitatum'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文从海滩沙或岸线植物中分离并鉴定该临床相关环境真菌。', 'medium', '培养分离、形态/生理观察和临床相关真菌分子鉴定', '海岸环境临床相关真菌监测', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE sp.slug = 'aspergillus-terreus-coastal'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文从海滩沙或岸线植物中分离并鉴定该临床相关环境真菌。', 'medium', '培养分离、形态/生理观察和临床相关真菌分子鉴定', '海岸环境临床相关真菌监测', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE sp.slug = 'aureobasidium-pullulans-coastal'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文从海滩沙或岸线植物中分离并鉴定该临床相关环境真菌。', 'medium', '培养分离、形态/生理观察和临床相关真菌分子鉴定', '海岸环境临床相关真菌监测', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE sp.slug = 'cryptococcus-neoformans-gattii-species-complex-coastal'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文从海滩沙或岸线植物中分离并鉴定该临床相关环境真菌。', 'medium', '培养分离、形态/生理观察和临床相关真菌分子鉴定', '海岸环境临床相关真菌监测', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE sp.slug = 'naganishia-albida-coastal'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文从海滩沙或岸线植物中分离并鉴定该临床相关环境真菌。', 'medium', '培养分离、形态/生理观察和临床相关真菌分子鉴定', '海岸环境临床相关真菌监测', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE sp.slug = 'naganishia-globosa-coastal'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文从海滩沙或岸线植物中分离并鉴定该临床相关环境真菌。', 'medium', '培养分离、形态/生理观察和临床相关真菌分子鉴定', '海岸环境临床相关真菌监测', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE sp.slug = 'papiliotrema-flavescens-coastal'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文从海滩沙或岸线植物中分离并鉴定该临床相关环境真菌。', 'medium', '培养分离、形态/生理观察和临床相关真菌分子鉴定', '海岸环境临床相关真菌监测', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE sp.slug = 'candida-tropicalis-coastal'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-parasiticus-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-brasiliensis-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-luchuensis-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-awamori-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-insuetus-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-aff-ustus-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-ustus-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT sp.id, ft.id, '论文在南非玉米样品中通过多标记分子方法识别该曲霉类群，并报告群体分布或毒素相关检测背景。', 'medium', 'ITS、部分 benA/CMD 和 BT2 多标记分子鉴定；群体分布与毒素检测', '玉米真菌污染与食品安全监测', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' WHERE sp.slug = 'aspergillus-welwitschiae-maize'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Sordariomycetes、Hypocreales、Bionectriaceae、Clonostachys；论文记录为 Clonostachys sp. 1。', '论文主要以 ITS/BLAST 和系统发育记录该分离株，未提供独立形态定量。', '1% 原油 MSM + DCPIP 7 d 完全澄清（+++）；IR 31.46 ± 0.01%', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '原油污染内生真菌生物修复初筛候选。', '条目保持 draft；BLAST 近缘名不等于已确认种。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'clonostachys-sp-1-ceqca-n5007'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Penicillium；论文记录为 Penicillium sp.。', '论文主要以 ITS/BLAST 和系统发育记录该分离株，未提供独立形态定量。', '1% 原油 MSM + DCPIP 10 d 部分澄清（+）；无 IR/GC 定量百分比', '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '原油污染内生真菌生物修复初筛候选。', '条目保持 draft；BLAST 近缘名不等于已确认种。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'penicillium-sp-ceqca-n5120'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Mucoromycota、Mucoromycetes、Mucorales、Mucoraceae、Mucor；论文记录为 Mucor indicus。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'mucor-indicus'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Mucoromycota、Mucoromycetes、Mucorales、Mucoraceae、Mucor；论文记录为 Mucor amphibiorum。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'mucor-amphibiorum'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Mucoromycota、Mucoromycetes、Mucorales、Mucoraceae、Mucor；论文记录为 Mucor racemosus。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'mucor-racemosus'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Mucoromycota、Mucoromycetes、Mucorales、Mucoraceae、Mucor；论文记录为 Mucor hiemalis。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'mucor-hiemalis'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Mucoromycota、Mucoromycetes、Mucorales、Rhizopodaceae、Rhizopus；论文记录为 Rhizopus stolonifer。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'rhizopus-stolonifer'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Mucoromycota、Mucoromycetes、Mucorales、Rhizopodaceae、Rhizopus；论文记录为 Rhizopus nigricans。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'rhizopus-nigricans'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Mucoromycota、Mucoromycetes、Mucorales、Rhizopodaceae、Rhizopus；论文记录为 Rhizopus nigra。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'rhizopus-nigra'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Penicillium；论文记录为 Penicillium oxalicum。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'penicillium-oxalicum'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Sordariomycetes、Hypocreales、Nectriaceae、Fusarium；论文记录为 Fusarium acuminatum。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'fusarium-acuminatum'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Sordariomycetes、Hypocreales、Nectriaceae、Fusarium；论文记录为 Fusarium equiseti。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'fusarium-equiseti'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Sordariomycetes、Hypocreales、Nectriaceae、Fusarium；论文记录为 Fusarium moniliforme。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'fusarium-moniliforme'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Sordariomycetes、Hypocreales、Nectriaceae、Fusarium；论文记录为 Fusarium dimerum。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'fusarium-dimerum'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Penicillium；论文记录为 Penicillium digitatum。', '论文依据菌落/显微形态并与已确认代表菌株比较；未给出本条目独立的菌落定量图像。', 'SDA + 氯霉素/庆大霉素；28℃、交替12 h光暗培养1周；论文报告致病性试验。', '尼日利亚 Enugu 州五个市场和农田采集的腐败水果与蔬菜组织', '水果蔬菜采后腐败和植物病原监测候选。', '植物病原/食品腐败相关；论文致病性试验不能外推到所有菌株，也不能替代食品安全风险评估；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'penicillium-digitatum'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus terreus。', '论文结合宏观、显微和分子特征，临床相关类群达到种或复合群层级。', 'SDA 或 Staib Agar；25℃培养21 d；记录沙样 CFU/g 干重和植物样品 CFU/cm²/mL，临床相关类群进一步分子鉴定。', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '海岸环境真菌群落、临床相关真菌监测和公共卫生风险调查。', '环境检出不等于当前样品导致人类感染；临床相关真菌条目保持待安全审核和 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-terreus-coastal'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Dothideomycetes、Dothideales、Aureobasidiaceae、Aureobasidium；论文记录为 Aureobasidium pullulans。', '论文结合宏观、显微和分子特征，临床相关类群达到种或复合群层级。', 'SDA 或 Staib Agar；25℃培养21 d；记录沙样 CFU/g 干重和植物样品 CFU/cm²/mL，临床相关类群进一步分子鉴定。', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '海岸环境真菌群落、临床相关真菌监测和公共卫生风险调查。', '环境检出不等于当前样品导致人类感染；临床相关真菌条目保持待安全审核和 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aureobasidium-pullulans-coastal'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Basidiomycota、Tremellomycetes、Tremellales、Cryptococcaceae、Cryptococcus；论文记录为 Cryptococcus neoformans/gattii species complex。', '论文结合宏观、显微和分子特征，临床相关类群达到种或复合群层级。', 'SDA 或 Staib Agar；25℃培养21 d；记录沙样 CFU/g 干重和植物样品 CFU/cm²/mL，临床相关类群进一步分子鉴定。', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '海岸环境真菌群落、临床相关真菌监测和公共卫生风险调查。', '环境检出不等于当前样品导致人类感染；临床相关真菌条目保持待安全审核和 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'cryptococcus-neoformans-gattii-species-complex-coastal'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Basidiomycota、Tremellomycetes、Tremellales、Cryptococcaceae、Naganishia；论文记录为 Naganishia albida。', '论文结合宏观、显微和分子特征，临床相关类群达到种或复合群层级。', 'SDA 或 Staib Agar；25℃培养21 d；记录沙样 CFU/g 干重和植物样品 CFU/cm²/mL，临床相关类群进一步分子鉴定。', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '海岸环境真菌群落、临床相关真菌监测和公共卫生风险调查。', '环境检出不等于当前样品导致人类感染；临床相关真菌条目保持待安全审核和 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'naganishia-albida-coastal'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Basidiomycota、Tremellomycetes、Tremellales、Cryptococcaceae、Naganishia；论文记录为 Naganishia globosa。', '论文结合宏观、显微和分子特征，临床相关类群达到种或复合群层级。', 'SDA 或 Staib Agar；25℃培养21 d；记录沙样 CFU/g 干重和植物样品 CFU/cm²/mL，临床相关类群进一步分子鉴定。', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '海岸环境真菌群落、临床相关真菌监测和公共卫生风险调查。', '环境检出不等于当前样品导致人类感染；临床相关真菌条目保持待安全审核和 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'naganishia-globosa-coastal'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Basidiomycota、Tremellomycetes、Tremellales、Cryptococcaceae、Papiliotrema；论文记录为 Papiliotrema flavescens。', '论文结合宏观、显微和分子特征，临床相关类群达到种或复合群层级。', 'SDA 或 Staib Agar；25℃培养21 d；记录沙样 CFU/g 干重和植物样品 CFU/cm²/mL，临床相关类群进一步分子鉴定。', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '海岸环境真菌群落、临床相关真菌监测和公共卫生风险调查。', '环境检出不等于当前样品导致人类感染；临床相关真菌条目保持待安全审核和 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'papiliotrema-flavescens-coastal'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Saccharomycetes、Saccharomycetales、Debaryomycetaceae、Candida；论文记录为 Candida tropicalis。', '论文结合宏观、显微和分子特征，临床相关类群达到种或复合群层级。', 'SDA 或 Staib Agar；25℃培养21 d；记录沙样 CFU/g 干重和植物样品 CFU/cm²/mL，临床相关类群进一步分子鉴定。', '西班牙大加那利岛东海岸海滩沙和岸线植物样品', '海岸环境真菌群落、临床相关真菌监测和公共卫生风险调查。', '环境检出不等于当前样品导致人类感染；临床相关真菌条目保持待安全审核和 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'candida-tropicalis-coastal'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus parasiticus。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-parasiticus-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus brasiliensis。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-brasiliensis-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus luchuensis。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-luchuensis-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus awamori。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-awamori-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus insuetus。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-insuetus-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus aff. ustus。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-aff-ustus-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus ustus。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-ustus-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT sp.id, '真菌界、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus；论文记录为 Aspergillus welwitschiae。', '论文按菌落描述和多基因分子标记区分曲霉类群。', '玉米样品分离；使用 ITS、部分 benA/CMD 和 BT2 标记；论文调查曲霉分布、真菌毒素和相关代谢物，不把群体结果写成单株产毒。', '南非西部和东部地区采集的玉米样品', '玉米真菌多样性、真菌毒素风险和食品安全监测。', '食品和饲料环境真菌风险需结合菌株级毒素检测；论文群体统计不等于该物种每个菌株必然产毒；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species sp WHERE sp.slug = 'aspergillus-welwitschiae-maize'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔原油污染点植物内生组织中记录 CEQCA-N5007；论文建立分类为 Clonostachys sp. 1，BLAST 为 Clonostachys rosea（100% ID、100% QC）。1% 原油 MSM + DCPIP 定性试验 7 d 完全澄清（+++）；IR 去除率 31.46 ± 0.01%，未报告 GC。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE sp.slug = 'clonostachys-sp-1-ceqca-n5007' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔原油污染点植物内生组织中记录 CEQCA-N5120；论文建立分类为 Penicillium sp.，BLAST 为 Penicillium chrysogenum（100% ID、100% QC）。1% 原油 MSM + DCPIP 定性试验 10 d 部分澄清（+）；未报告 IR/GC 百分比。', 'low', 68
FROM species sp JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE sp.slug = 'penicillium-sp-ceqca-n5120' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Mucor indicus，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'mucor-indicus' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Mucor amphibiorum，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'mucor-amphibiorum' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Mucor racemosus，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'mucor-racemosus' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Mucor hiemalis，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'mucor-hiemalis' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Rhizopus stolonifer，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'rhizopus-stolonifer' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Rhizopus nigricans，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'rhizopus-nigricans' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Rhizopus nigra，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'rhizopus-nigra' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Penicillium oxalicum，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'penicillium-oxalicum' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Fusarium acuminatum，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'fusarium-acuminatum' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Fusarium equiseti，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'fusarium-equiseti' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Fusarium moniliforme，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'fusarium-moniliforme' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Fusarium dimerum，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'fusarium-dimerum' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Udoh 等（2015）在尼日利亚 Enugu 州腐败水果和蔬菜组织中分离到 Penicillium digitatum，并将其列为采后腐败相关真菌；论文报告分离真菌在相应样品上的致病性试验结果。', 'medium', 78
FROM species sp JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.54027') WHERE sp.slug = 'penicillium-digitatum' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸样品中分离并鉴定 Aspergillus terreus；该研究将其纳入海岸环境真菌群落或临床相关真菌监测。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.146022') WHERE sp.slug = 'aspergillus-terreus-coastal' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸样品中分离并鉴定 Aureobasidium pullulans；该研究将其纳入海岸环境真菌群落或临床相关真菌监测。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.146022') WHERE sp.slug = 'aureobasidium-pullulans-coastal' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸样品中分离并鉴定 Cryptococcus neoformans/gattii species complex；该研究将其纳入海岸环境真菌群落或临床相关真菌监测。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.146022') WHERE sp.slug = 'cryptococcus-neoformans-gattii-species-complex-coastal' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸样品中分离并鉴定 Naganishia albida；该研究将其纳入海岸环境真菌群落或临床相关真菌监测。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.146022') WHERE sp.slug = 'naganishia-albida-coastal' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸样品中分离并鉴定 Naganishia globosa；该研究将其纳入海岸环境真菌群落或临床相关真菌监测。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.146022') WHERE sp.slug = 'naganishia-globosa-coastal' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸样品中分离并鉴定 Papiliotrema flavescens；该研究将其纳入海岸环境真菌群落或临床相关真菌监测。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.146022') WHERE sp.slug = 'papiliotrema-flavescens-coastal' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Carrasco-Acosta 和 Garcia-Jimenez（2024）从西班牙大加那利岛海岸样品中分离并鉴定 Candida tropicalis；该研究将其纳入海岸环境真菌群落或临床相关真菌监测。', 'medium', 82
FROM species sp JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.146022') WHERE sp.slug = 'candida-tropicalis-coastal' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus parasiticus；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-parasiticus-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus brasiliensis；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-brasiliensis-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus luchuensis；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-luchuensis-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus awamori；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-awamori-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus insuetus；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-insuetus-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus aff. ustus；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-aff-ustus-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus ustus；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-ustus-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT sp.id, ft.id, l.id, 'Nji 等（2022）在南非玉米样品中通过 ITS、部分 benA/CMD 和 BT2 标记识别 Aspergillus welwitschiae；论文还报告曲霉分布及真菌毒素相关检测背景，不能据此断言每个菌株均产毒。', 'medium', 80
FROM species sp JOIN function_tags ft ON ft.code = 'food-safety-risk' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2022.123011') WHERE sp.slug = 'aspergillus-welwitschiae-maize' AND NOT EXISTS (SELECT 1 FROM evidences ev WHERE ev.species_id = sp.id AND ev.literature_id = l.id AND ev.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '环境生物技术与石油污染修复', '厄瓜多尔原油污染内生真菌筛选', '需把DCPIP定性筛选与IR/GC定量结果按菌株区分，避免将BLAST近缘名写成确认种。', '按菌株代码、DCPIP澄清等级和已报告的IR数据建档。', '完全澄清（+++）；IR 31.46 ± 0.01%', 'research', 'Total Petroleum Hydrocarbon Degradation by Endophytic Fungi from the Ecuadorian Amazon; DOI: 10.4236/aim.2018.812070' FROM species sp WHERE sp.slug = 'clonostachys-sp-1-ceqca-n5007' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '厄瓜多尔原油污染内生真菌筛选');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '环境生物技术与石油污染修复', '厄瓜多尔原油污染内生真菌筛选', '需把DCPIP定性筛选与IR/GC定量结果按菌株区分，避免将BLAST近缘名写成确认种。', '按菌株代码、DCPIP澄清等级和已报告的IR数据建档。', '部分澄清（+）；无 IR/GC 百分比', 'research', 'Total Petroleum Hydrocarbon Degradation by Endophytic Fungi from the Ecuadorian Amazon; DOI: 10.4236/aim.2018.812070' FROM species sp WHERE sp.slug = 'penicillium-sp-ceqca-n5120' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '厄瓜多尔原油污染内生真菌筛选');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'mucor-indicus' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'mucor-amphibiorum' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'mucor-racemosus' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'mucor-hiemalis' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'rhizopus-stolonifer' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'rhizopus-nigricans' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'rhizopus-nigra' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'penicillium-oxalicum' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'fusarium-acuminatum' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'fusarium-equiseti' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'fusarium-moniliforme' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'fusarium-dimerum' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '食品与植物病害监测', '尼日利亚水果蔬菜采后腐败监测', '采后腐败真菌可能造成产量损失、品质下降和潜在真菌毒素暴露。', '通过培养分离、形态观察和致病性试验记录腐败相关真菌。', '论文将该菌列为相应水果或蔬菜腐败相关分离株，并报告致病性试验结果。', 'research', 'Studies on Fungi Responsible for the Spoilage/Deterioration of Some Edible Fruits and Vegetables; DOI: 10.4236/aim.2015.54027' FROM species sp WHERE sp.slug = 'penicillium-digitatum' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '尼日利亚水果蔬菜采后腐败监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '公共卫生与环境监测', '大加那利岛海岸环境真菌监测', '海岸沙和岸线植物可能成为临床相关环境真菌的储库。', '结合培养计数、形态观察和分子鉴定监测海岸样品。', '论文在海滩沙或岸线植物样品中检出并鉴定该临床相关环境真菌。', 'research', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp WHERE sp.slug = 'aspergillus-terreus-coastal' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '大加那利岛海岸环境真菌监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '公共卫生与环境监测', '大加那利岛海岸环境真菌监测', '海岸沙和岸线植物可能成为临床相关环境真菌的储库。', '结合培养计数、形态观察和分子鉴定监测海岸样品。', '论文在海滩沙或岸线植物样品中检出并鉴定该临床相关环境真菌。', 'research', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp WHERE sp.slug = 'aureobasidium-pullulans-coastal' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '大加那利岛海岸环境真菌监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '公共卫生与环境监测', '大加那利岛海岸环境真菌监测', '海岸沙和岸线植物可能成为临床相关环境真菌的储库。', '结合培养计数、形态观察和分子鉴定监测海岸样品。', '论文在海滩沙或岸线植物样品中检出并鉴定该临床相关环境真菌。', 'research', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp WHERE sp.slug = 'cryptococcus-neoformans-gattii-species-complex-coastal' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '大加那利岛海岸环境真菌监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '公共卫生与环境监测', '大加那利岛海岸环境真菌监测', '海岸沙和岸线植物可能成为临床相关环境真菌的储库。', '结合培养计数、形态观察和分子鉴定监测海岸样品。', '论文在海滩沙或岸线植物样品中检出并鉴定该临床相关环境真菌。', 'research', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp WHERE sp.slug = 'naganishia-albida-coastal' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '大加那利岛海岸环境真菌监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '公共卫生与环境监测', '大加那利岛海岸环境真菌监测', '海岸沙和岸线植物可能成为临床相关环境真菌的储库。', '结合培养计数、形态观察和分子鉴定监测海岸样品。', '论文在海滩沙或岸线植物样品中检出并鉴定该临床相关环境真菌。', 'research', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp WHERE sp.slug = 'naganishia-globosa-coastal' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '大加那利岛海岸环境真菌监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '公共卫生与环境监测', '大加那利岛海岸环境真菌监测', '海岸沙和岸线植物可能成为临床相关环境真菌的储库。', '结合培养计数、形态观察和分子鉴定监测海岸样品。', '论文在海滩沙或岸线植物样品中检出并鉴定该临床相关环境真菌。', 'research', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp WHERE sp.slug = 'papiliotrema-flavescens-coastal' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '大加那利岛海岸环境真菌监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '公共卫生与环境监测', '大加那利岛海岸环境真菌监测', '海岸沙和岸线植物可能成为临床相关环境真菌的储库。', '结合培养计数、形态观察和分子鉴定监测海岸样品。', '论文在海滩沙或岸线植物样品中检出并鉴定该临床相关环境真菌。', 'research', 'Fungi Associated with Sand and Plants from Marine Coastlines: Potential Relevance for Human Health; DOI: 10.4236/aim.2024.146022' FROM species sp WHERE sp.slug = 'candida-tropicalis-coastal' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '大加那利岛海岸环境真菌监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-parasiticus-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-brasiliensis-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-luchuensis-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-awamori-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-insuetus-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-aff-ustus-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-ustus-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT sp.id, '粮食与饲料安全', '南非玉米曲霉与食品安全监测', '玉米样品中的曲霉及相关代谢物需要进行群体和菌株级食品安全监测。', '结合多标记分子鉴定、分布统计和毒素/代谢物检测评估玉米风险。', '论文报告该曲霉类群在玉米样品中的分布，并结合群体样品进行真菌毒素相关检测。', 'research', 'Biodiversity and Distribution of Aspergillus and Their Toxins in Maize from Western and Eastern Regions of South Africa; DOI: 10.4236/aim.2022.123011' FROM species sp WHERE sp.slug = 'aspergillus-welwitschiae-maize' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = sp.id AND a.scenario = '南非玉米曲霉与食品安全监测');

COMMIT;

