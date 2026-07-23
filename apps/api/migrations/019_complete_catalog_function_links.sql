INSERT INTO species_functions(species_id,function_tag_id,description,function_strength,verification_method,applicable_environment,confidence_score)
SELECT s.id,ft.id,'基础功能与酶学研究资料归档。','low','分类数据库与实验资料复核','受控研究环境',60
FROM species s CROSS JOIN function_tags ft
WHERE ft.code='enzyme-production'
  AND NOT EXISTS(SELECT 1 FROM species_functions sf WHERE sf.species_id=s.id);
