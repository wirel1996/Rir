class BuildingObjectsController < ApplicationController
  before_action :set_category
  before_action :set_building_object, only: [:show, :edit, :update, :destroy]
  
  def index
    @building_objects = @category.building_objects.includes(:object_info)
  end
  
  def show
  end
  
  def new
    @building_object = @category.building_objects.build
  end
  
  def create
    @building_object = @category.building_objects.build(building_object_params)
    
    if @building_object.save
      redirect_to category_building_object_path(@category, @building_object), notice: 'Объект успешно создан.'
    else
      render :new
    end
  end
  
  def edit
  end
  
  def update
    if @building_object.update(building_object_params)
      redirect_to category_building_object_path(@category, @building_object), notice: 'Объект успешно обновлен.'
    else
      render :edit
    end
  end
  
  def destroy
    @building_object.destroy
    redirect_to category_building_objects_url(@category), notice: 'Объект успешно удален.'
  end
  
  def import_excel
    if params[:file].present?
      begin
        spreadsheet = Roo::Spreadsheet.open(params[:file].path)
        header = spreadsheet.row(1)
        
        (2..spreadsheet.last_row).each do |i|
          row = Hash[[header, spreadsheet.row(i)].transpose]
          
          # Создаем или находим объект по адресу
          building_object = @category.building_objects.find_or_create_by!(name: row['Адрес объекта'])
          
          # Создаем или обновляем информацию об объекте
          object_info = building_object.object_info || building_object.build_object_info
          
          object_info.update!(
            address: row['Адрес объекта'],
            managing_organization_id: row['управляющая организация'],
            service_organization_id: row['обслуживающая организация'],
            identifier: row['Идентификатор'],
            quarter: row['квартал'],
            south_highway: row['Южная магистраль'],
            launch_queue_2023: row['Очередь запуска 2023'],
            launch_queue_2024: row['Очередь запуска 2024'],
            sar: row['САР'],
            primary_repeated: row['первичного/ повторного'],
            notes: row['Примечание'],
            not_allowed: row['не допускается'].present?,
            reason: row['Причина'],
            has_metering_device: row['Наличие ПУ'].present?,
            metering_device_admission_date: row['Дата допуска ОДПУ'],
            metering_device_admission_act: row['Допуск до по акту ввода ОДПУ'],
            metering_device_removal_date: row['Дата вывода ОДПУ'],
            removal_reason: row['Причина'],
            verification_date: row['ГП поверка'],
            inspection_date: row['Дата проверки'],
            violations: row['Нарушения'],
            violation_fix_date: row['Дата устранение нарушения'],
            verifier: row['Поверитель'],
            project_approval_date: row['Дата согласование проекта'],
            heating_load: row['нагрузка отопление'],
            hot_water_load: row['нагрузка ГВС'],
            contract_flow: row['Договорной расход'],
            
            # Оборудование
            heat_calculator: row['Тепловычислитель'],
            supply_flowmeter: row['Расходомер подача'],
            return_flowmeter: row['Расходомер обратка'],
            supply_temp_sensor: row['Датчик температуры подача'],
            return_temp_sensor: row['Датчик температуры обратка'],
            supply_pressure_sensor: row['Датчик давления подача'],
            return_pressure_sensor: row['Датчик давления обратка'],
            hot_water_flowmeter_1: row['Расходомер ГВС'],
            hot_water_flowmeter_2: row['Расходомер ГВС'],
            hot_water_temp_sensor_1: row['Датчик температуры ГВС'],
            hot_water_temp_sensor_2: row['Датчик температуры ГВС'],
            hot_water_pressure_sensor_1: row['Датчик давления ГВС'],
            hot_water_pressure_sensor_2: row['Датчик давления ГВС'],
            
            # Серийные номера
            heat_calculator_number: row['тепловычислитель №'],
            flowmeter_number_1: row['расходомер №'],
            flowmeter_number_2: row['расходомер №'],
            temp_sensor_number_1: row['Датчик температуры №'],
            temp_sensor_number_2: row['Датчик температуры №'],
            pressure_sensor_number_1: row['Датчик давления №'],
            pressure_sensor_number_2: row['Датчик давления №'],
            hot_water_flowmeter_number_1: row['Расходомер ГВС №'],
            hot_water_flowmeter_number_2: row['Расходомер ГВС №'],
            hot_water_temp_sensor_number_1: row['Датчик температуры ГВС №'],
            hot_water_temp_sensor_number_2: row['Датчик температуры ГВС №'],
            hot_water_pressure_sensor_number_1: row['Датчик давления ГВС №'],
            hot_water_pressure_sensor_number_2: row['Датчик давления ГВС №'],
            
            # Даты поверки
            heat_calculator_verification_date: row['Дата поверки тепловычислителя'],
            flowmeter_verification_date_1: row['Дата поверки расходомера'],
            flowmeter_verification_date_2: row['Дата поверки расходомера'],
            temp_sensor_verification_date_1: row['Дата поверки датчика температуры'],
            temp_sensor_verification_date_2: row['Дата поверки датчика температуры'],
            pressure_sensor_verification_date_1: row['Дата поверки датчика давления'],
            pressure_sensor_verification_date_2: row['Дата поверки датчика давления'],
            hot_water_flowmeter_verification_date_1: row['Дата поверки расходомера ГВС'],
            hot_water_flowmeter_verification_date_2: row['Дата поверки расходомера ГВС'],
            hot_water_temp_sensor_verification_date_1: row['Дата поверки датчика температуры ГВС'],
            hot_water_temp_sensor_verification_date_2: row['Дата поверки датчика температуры ГВС'],
            hot_water_pressure_sensor_verification_date_1: row['Дата поверки датчика давления ГВС'],
            hot_water_pressure_sensor_verification_date_2: row['Дата поверки датчика давления ГВС'],
            next_verification_date: row['Ближайшая дата поверки'],
            verification_2026: row['Поверка 2026 да'].present?,
            verification_date_general: row['Дата поверки'],
            
            # Акты и пломбы
            act_date: row['Дата акта от'],
            commissioning_date: row['Дата ввода'],
            heat_calculator_seal: row['Пломба тепловычислитель №'],
            flowmeter_seal_1: row['Пломба расходомер №'],
            flowmeter_seal_2: row['Пломба расходомер №'],
            temp_sensor_seal_1: row['Пломба датчик температуры №'],
            temp_sensor_seal_2: row['Пломба датчик температуры №'],
            pressure_sensor_seal_1: row['Пломба датчик давления №'],
            pressure_sensor_seal_2: row['Пломба датчик давления №'],
            hot_water_flowmeter_seal_1: row['Пломба расходомер ГВС №'],
            hot_water_flowmeter_seal_2: row['Пломба расходомер ГВС №'],
            hot_water_temp_sensor_seal_1: row['Пломба датчик температуры ГВС №'],
            hot_water_temp_sensor_seal_2: row['Пломба датчик температуры ГВС №'],
            hot_water_pressure_sensor_seal_1: row['Пломба датчик давления ГВС №'],
            hot_water_pressure_sensor_seal_2: row['Пломба датчик давления ГВС №'],
            
            # Даты сверки пломб
            seal_check_date_2022_2023: row['Дата сверки пломб 2022-2023'],
            seal_check_date_2021_2022: row['Дата сверки пломб 2021-2022'],
            
            # Системные характеристики
            frt: row['ФРТ'],
            system_type: row['тип системы закрытая /открытая'],
            dependency_type: row['зависимая/ независимая'],
            
            # Показания
            readings_date: row['Дата показаний'],
            q_reading: row['Q'],
            m1_reading: row['M1'],
            v1_reading: row['V1'],
            m2_reading: row['M2'],
            v2_reading: row['V2'],
            t1_reading: row['t1'],
            t2_reading: row['t2'],
            p1_reading: row['P1'],
            p2_reading: row['P2'],
            
            # Дополнительная информация
            position: row['должность'],
            accepted_by: row['Принимал'],
            circulation_scheme: row['Схема циркуляция в межотопительный период']
          )
        end
        
        redirect_to category_building_objects_path(@category), notice: 'Данные успешно импортированы из Excel.'
      rescue => e
        redirect_to category_building_objects_path(@category), 
                    alert: "Ошибка при импорте: #{e.message}"
      end
    else
      redirect_to category_building_objects_path(@category), 
                  alert: 'Пожалуйста, выберите файл для импорта.'
    end
  end
  
  private
  
  def set_category
    @category = Category.find(params[:category_id])
  end
  
  def set_building_object
    @building_object = @category.building_objects.find(params[:id])
  end
  
  def building_object_params
    params.require(:building_object).permit(:name, :managing_organization_id, :service_organization_id, :owner_organization_id)
  end
end
