class CreateTerms < ActiveRecord::Migration[8.1]
  def change
    create_table :terms do |t|
      t.string :term
      t.text :description

      t.timestamps
    end
  end
end
