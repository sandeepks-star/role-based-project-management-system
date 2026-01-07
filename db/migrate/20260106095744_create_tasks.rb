class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :name
      t.text :description
      t.string :status
      t.string :priority
      t.belongs_to :project

      t.timestamps
    end
  end
end
