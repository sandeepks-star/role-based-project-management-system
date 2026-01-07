class RemoveColumnFromTasks < ActiveRecord::Migration[8.1]
  def change
    remove_column :tasks, :project_id
  end
end
