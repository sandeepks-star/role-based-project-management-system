class RemoveProjectIdColumnFromTask < ActiveRecord::Migration[8.1]
  def change
    remove_column :tasks, :projects_id
  end
end
