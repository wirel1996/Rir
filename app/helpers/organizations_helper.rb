module OrganizationsHelper
  def organization_status_class(status)
    case status
    when 'active'
      'bg-success'
    when 'inactive'
      'bg-secondary'
    when 'suspended'
      'bg-warning'
    end
  end

  def organization_type_icon(type)
    case type
    when 'managing'
      'bi bi-building'
    when 'service'
      'bi bi-tools'
    when 'contractor'
      'bi bi-hammer'
    when 'supplier'
      'bi bi-truck'
    when 'owner'
      'bi bi-person'
    end
  end
end 