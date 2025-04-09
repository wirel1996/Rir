class Reading < ApplicationRecord
  belongs_to :building_object
  belongs_to :meter

  validates :reading_date, presence: true
  validates :value, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :accepted_by, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending accepted rejected] }
  validate :reading_date_not_in_future
  validate :value_greater_than_previous

  before_validation :set_default_status, on: :create
  before_validation :set_building_object_from_meter, on: :create

  enum status: {
    pending: 'pending',
    accepted: 'accepted',
    rejected: 'rejected'
  }

  private

  def reading_date_not_in_future
    if reading_date.present? && reading_date > Date.current
      errors.add(:reading_date, "не может быть в будущем")
    end
  end

  def value_greater_than_previous
    return unless value.present? && meter.present? && reading_date.present?

    previous_reading = meter.readings
      .where('reading_date < ?', reading_date)
      .order(reading_date: :desc)
      .first

    if previous_reading && value < previous_reading.value
      errors.add(:value, "не может быть меньше предыдущего показания (#{previous_reading.value})")
    end
  end

  def set_default_status
    self.status ||= 'pending'
  end

  def set_building_object_from_meter
    self.building_object = meter.building_object if meter.present?
  end
end 