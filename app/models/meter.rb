class Meter < ApplicationRecord
  belongs_to :building_object

  # Типы приборов учета
  enum meter_type: {
    heat_meter: 'Теплосчетчик',
    water_meter: 'Расходомер',
    temperature_meter: 'Термометр',
    pressure_meter: 'Датчик давления'
  }

  # Статусы прибора
  enum status: {
    active: 'В эксплуатации',
    inactive: 'В поверке',
    broken: 'Сломан'
  }

  # Валидации
  validates :model, presence: true
  validates :serial_number, presence: true, uniqueness: { scope: :building_object_id }
  validates :verification_date, presence: true
  validate :verification_date_not_in_future
  validates :next_verification_date, presence: true
  validates :meter_type, presence: true
  validates :status, presence: true

  # Ассоциации
  has_many :readings, dependent: :destroy
  has_many :seals, as: :sealable, dependent: :destroy

  # Callbacks
  before_validation :set_default_status, on: :create
  before_save :set_next_verification_date

  def meter_type_text
    case meter_type
    when 'heat_meter'
      'Теплосчетчик'
    when 'water_meter'
      'Расходомер'
    when 'temperature_meter'
      'Термометр'
    when 'pressure_meter'
      'Манометр'
    else
      meter_type
    end
  end

  def status_text
    case status
    when 'active'
      'В эксплуатации'
    when 'inactive'
      'В поверке'
    when 'broken'
      'Сломан'
    else
      status
    end
  end

  private

  def set_default_status
    self.status ||= :active
  end

  def set_next_verification_date
    return unless verification_date_changed? && verification_date.present?
    self.next_verification_date = verification_date + 4.years
  end

  def verification_date_not_in_future
    if verification_date.present? && verification_date > Date.current
      errors.add(:verification_date, "не может быть в будущем")
    end
  end
end 