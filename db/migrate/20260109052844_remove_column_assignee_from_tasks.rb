class RemoveColumnAssigneeFromTasks < ActiveRecord::Migration[8.1]
  def change
    remove_column :tasks, :assignee, :string
  end
end
