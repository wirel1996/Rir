class ObjectInfo < ApplicationRecord
  belongs_to :building_object
  
  validates :address, presence: true
  validates :area, numericality: { greater_than: 0 }, allow_nil: true
  validates :year_built, numericality: { only_integer: true, greater_than: 1800, less_than_or_equal_to: Time.current.year }, allow_nil: true
  validates :status, presence: true
  validates :identifier, uniqueness: true, allow_blank: true
  
  # Преобразование строковых дат в объекты Date перед сохранением
  before_save :convert_dates
  
  private
  
  def convert_dates
    date_fields = [
      :metering_device_admission_date, :metering_device_removal_date,
      :verification_date, :inspection_date, :violation_fix_date,
      :project_approval_date, :heat_calculator_verification_date,
      :flowmeter_verification_date_1, :flowmeter_verification_date_2,
      :temp_sensor_verification_date_1, :temp_sensor_verification_date_2,
      :pressure_sensor_verification_date_1, :pressure_sensor_verification_date_2,
      :hot_water_flowmeter_verification_date_1, :hot_water_flowmeter_verification_date_2,
      :hot_water_temp_sensor_verification_date_1, :hot_water_temp_sensor_verification_date_2,
      :hot_water_pressure_sensor_verification_date_1, :hot_water_pressure_sensor_verification_date_2,
      :next_verification_date, :verification_date_general,
      :act_date, :commissioning_date,
      :seal_check_date_2022_2023, :seal_check_date_2021_2022,
      :readings_date
    ]
    
    date_fields.each do |field|
      if self[field].is_a?(String) && !self[field].blank?
        begin
          self[field] = Date.parse(self[field])
        rescue ArgumentError
          # Если не удалось преобразовать дату, оставляем как есть
        end
      end
    end
  end
end
