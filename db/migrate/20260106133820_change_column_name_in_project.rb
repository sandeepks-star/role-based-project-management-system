class ChangeColumnNameInProject < ActiveRecord::Migration[8.1]
  def change
    rename_column :projects, :title, :project_name
    rename_column :tasks, :name, :title
  end
end
