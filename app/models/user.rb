class User < ApplicationRecord

  has_secure_password

  validates :name, :email, :password_digest, presence:true
  validates :email, uniqueness:true
  validates :password_digest, length: {minimum:6, maximum:10}
end
