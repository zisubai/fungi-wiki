INSERT INTO literatures(title,journal,source_url,abstract,source_type)
SELECT s.latin_name||' taxonomy record','NCBI Taxonomy',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name='||replace(s.latin_name,' ','+'),
       s.latin_name||' 的分类、命名及关联序列资源入口。','database'
FROM species s
WHERE NOT EXISTS(SELECT 1 FROM evidences e WHERE e.species_id=s.id)
  AND NOT EXISTS(SELECT 1 FROM literatures l WHERE l.title=s.latin_name||' taxonomy record');

INSERT INTO evidences(species_id,function_tag_id,literature_id,conclusion,evidence_level,evidence_score)
SELECT s.id,
       (SELECT sf.function_tag_id FROM species_functions sf WHERE sf.species_id=s.id ORDER BY sf.confidence_score DESC LIMIT 1),
       l.id,
       s.latin_name||' 已纳入分类与功能目录；具体功能强度和应用效果需要结合菌株级实验复核。',
       'medium',70
FROM species s JOIN literatures l ON l.title=s.latin_name||' taxonomy record'
WHERE NOT EXISTS(SELECT 1 FROM evidences e WHERE e.species_id=s.id);

INSERT INTO application_cases(species_id,industry,scenario,problem,solution,result_summary,maturity_level,source)
SELECT s.id,
       CASE WHEN s.safety_level IN ('BSL-2','BSL-3') THEN '医学与安全研究' ELSE '微生物资源研究' END,
       s.chinese_name||'菌株功能评估',
       '需要建立可检索、可追溯并可实验验证的菌种资源。',
       '结合分类、培养条件、功能标签与证据记录开展菌株级验证。',
       '已形成结构化候选数据，实际应用结论须由目标场景实验确认。',
       'research','NCBI Taxonomy 与公开资料索引'
FROM species s WHERE NOT EXISTS(SELECT 1 FROM application_cases a WHERE a.species_id=s.id);
