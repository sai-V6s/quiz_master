class CreateTagTerms < ActiveRecord::Migration[8.1]
  def change
    create_table :tag_terms do |t|
      t.references :term, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end
  end
end
