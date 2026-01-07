class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :title
      t.string :status
      t.date :start_date
      t.date :end_date
      t.string :assignee
      t.belongs_to :user

      t.timestamps
    end
  end
end
