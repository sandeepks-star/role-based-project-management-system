class AddReferenceUserToTask < ActiveRecord::Migration[8.1]
  def change
    add_reference :tasks, :projects, foreign_key: true
  end
end
