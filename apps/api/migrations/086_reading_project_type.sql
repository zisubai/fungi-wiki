ALTER TABLE design_projects
  DROP CONSTRAINT design_projects_target_type_check,
  ADD CONSTRAINT design_projects_target_type_check CHECK (target_type IN ('function','product','reading'));
