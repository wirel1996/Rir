class BuildingObject < ApplicationRecord
  belongs_to :category
  belongs_to :managing_organization, class_name: 'Organization', optional: true
  belongs_to :service_organization, class_name: 'Organization', optional: true
  belongs_to :owner_organization, class_name: 'Organization', optional: true
  has_one :object_info, dependent: :destroy
  has_many :meters, dependent: :destroy
  has_many :seals, as: :sealable, dependent: :destroy
  has_many :readings, dependent: :destroy

  validates :name, presence: true
  validates :category, presence: true

  def managing_organization_name
    managing_organization&.name || 'Не указана'
  end

  def service_organization_name
    service_organization&.name || 'Не указана'
  end

  def owner_organization_name
    owner_organization&.name || 'Не указана'
  end
end
