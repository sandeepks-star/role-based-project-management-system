class RemoveCoulmnFromProject < ActiveRecord::Migration[8.1]
  def change
    remove_column :projects, :assignee, :string
  end
end
