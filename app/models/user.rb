class User < ApplicationRecord
  has_secure_password
  enum :role, { admin: "admin", employee: "employee" }, validate: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true
end
