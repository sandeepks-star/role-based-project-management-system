class Developer < User
  has_and_belongs_to_many :projects, foreign_key: "user_id", dependent: :destroy
  has_and_belongs_to_many :tasks, foreign_key: "user_id", dependent: :destroy
end
