class Organization < ApplicationRecord
  # Валидации
  validates :name, presence: true
  validates :inn, presence: true, uniqueness: true,
                 format: { with: /\A\d{10}|\d{12}\z/, message: "должен содержать 10 или 12 цифр" }
  validates :organization_type, presence: true
  validates :status, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true }
  validates :website, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]), allow_blank: true }
  validates :phone, format: { with: /\A\+?[\d\s-]+\z/, allow_blank: true }
  validates :contact_phone, format: { with: /\A\+?[\d\s-]+\z/, allow_blank: true }
  validates :contact_email, format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true }

  # Перечисления
  enum organization_type: {
    managing: 'managing',           # Управляющая организация
    service: 'service',            # Обслуживающая организация
    contractor: 'contractor',       # Подрядная организация
    supplier: 'supplier',          # Поставщик
    owner: 'owner'                 # Собственник
  }

  enum status: {
    active: 'active',              # Активная
    inactive: 'inactive',          # Неактивная
    suspended: 'suspended'         # Приостановлена
  }

  # Колбэки
  before_validation :normalize_attributes

  private

  def normalize_attributes
    self.inn = inn.to_s.strip
    self.phone = normalize_phone(phone) if phone.present?
    self.contact_phone = normalize_phone(contact_phone) if contact_phone.present?
    self.website = normalize_website(website) if website.present?
  end

  def normalize_phone(phone_number)
    phone_number.gsub(/[^\d+]/, '')
  end

  def normalize_website(url)
    url = "http://#{url}" unless url =~ /\A#{URI::DEFAULT_PARSER.make_regexp}\z/
    url
  end
end 