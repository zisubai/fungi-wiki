ALTER TABLE species ADD COLUMN organism_type VARCHAR(32) NOT NULL DEFAULT 'bacteria';

ALTER TABLE species ADD CONSTRAINT species_organism_type_check
CHECK (organism_type IN ('bacteria', 'fungi', 'archaea', 'virus', 'other'));

CREATE INDEX idx_species_organism_type ON species(organism_type);
