class Section < ApplicationRecord
  belongs_to :subject, optional: true

  has_many :classlists, dependent: :destroy
  has_many :students, through: :classlists
end
