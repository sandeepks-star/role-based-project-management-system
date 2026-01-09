class Developer < User
  has_and_belongs_to_many :projects, foreign_key: "user_id", table_name: 'projects_developers' , dependent: :destroy
  has_and_belongs_to_many :tasks, foreign_key: "user_id", table_name: 'tasks_users' , dependent: :destroy
end
