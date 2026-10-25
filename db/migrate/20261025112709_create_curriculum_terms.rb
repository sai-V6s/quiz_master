class CreateCurriculumTerms < ActiveRecord::Migration[8.1]
  def change
    create_table :curriculum_terms do |t|
      t.references :term, null: false, foreign_key: true
      t.references :curriculum, null: false, foreign_key: true

      t.timestamps
    end
  end
end
