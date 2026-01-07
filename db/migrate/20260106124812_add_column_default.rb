class AddColumnDefault < ActiveRecord::Migration[8.1]
  def change
    change_column_default :projects, :status, from: nil, to: "pending"
  end
end
