class CreateCurriculums < ActiveRecord::Migration[8.1]
  def change
    create_table :curriculums do |t|
      t.string :curriculum_name
      t.string :task_name
      t.string :course

      t.timestamps
    end
  end
end
