module ReadingsHelper
  def reading_status_class(status)
    case status
    when 'pending'
      'bg-warning'
    when 'accepted'
      'bg-success'
    when 'rejected'
      'bg-danger'
    end
  end

  def reading_status_text(status)
    case status
    when 'pending'
      'На проверке'
    when 'accepted'
      'Принято'
    when 'rejected'
      'Отклонено'
    end
  end
end 