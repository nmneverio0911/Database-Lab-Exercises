class Section < ApplicationRecord
  has_many :classlists, dependent: :destroy
  has_many :students, through: :classlists
end
