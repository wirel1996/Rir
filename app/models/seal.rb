class Seal < ApplicationRecord
  belongs_to :building_object

  # Валидации
  validates :number, presence: true, uniqueness: { scope: :building_object_id }
  validates :installation_date, presence: true
  validates :seal_type, presence: true
  validates :installed_by, presence: true
  validates :building_object_id, presence: true

  validate :installation_date_not_in_future

  # Полиморфная ассоциация
  belongs_to :sealable, polymorphic: true, optional: true

  # Callbacks
  before_validation :normalize_number

  # Типы пломб
  enum seal_type: {
    magnetic: 'Магнитная',
    plastic: 'Пластиковая',
    paper: 'Бумажная'
  }

  def seal_type_text
    case seal_type
    when 'magnetic'
      'Магнитная'
    when 'plastic'
      'Пластиковая'
    when 'paper'
      'Бумажная'
    else
      seal_type
    end
  end

  private

  def normalize_number
    self.number = number.strip if number.present?
  end

  def installation_date_not_in_future
    if installation_date.present? && installation_date > Date.current
      errors.add(:installation_date, "не может быть в будущем")
    end
  end
end