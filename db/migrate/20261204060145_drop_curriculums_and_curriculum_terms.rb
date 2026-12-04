class DropCurriculumsAndCurriculumTerms < ActiveRecord::Migration[8.1]
def up
  drop_table :curriculum_terms
  drop_table :curriculums
end

def down
  raise ActiveRecord::IrreversibleMigration
end
end
