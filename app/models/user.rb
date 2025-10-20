class User < ApplicationRecord
  has_many :submissions

  enum :role, { default: 0, manager: 1, admin: 2 }
  
end
