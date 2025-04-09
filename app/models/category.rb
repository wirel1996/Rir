class Category < ApplicationRecord
  has_many :building_objects, dependent: :destroy
  
  validates :name, presence: true
  validates :description, presence: true
end
