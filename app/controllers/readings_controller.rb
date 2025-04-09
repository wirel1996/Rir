class ReadingsController < ApplicationController
  before_action :set_category
  before_action :set_building_object
  before_action :set_meter
  before_action :set_reading, only: [:show, :edit, :update, :destroy]

  def index
    @readings = @meter.readings.order(reading_date: :desc)
  end

  def show
  end

  def new
    @reading = @meter.readings.build(reading_date: Date.current)
  end

  def edit
  end

  def create
    @reading = @meter.readings.build(reading_params.merge(
      building_object_id: @building_object.id,
      status: 'pending',
      accepted_by: 'system'
    ))

    if @reading.save
      redirect_to category_building_object_meter_readings_path(@category, @building_object, @meter), notice: 'Показание успешно добавлено.'
    else
      flash.now[:alert] = 'Ошибка при добавлении показания'
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @reading.update(reading_params)
      redirect_to category_building_object_meter_readings_path(@category, @building_object, @meter), notice: 'Показание успешно обновлено.'
    else
      flash.now[:alert] = 'Ошибка при обновлении показания'
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @reading.destroy
      redirect_to category_building_object_meter_readings_path(@category, @building_object, @meter), notice: 'Показание успешно удалено.'
    else
      redirect_to category_building_object_meter_readings_path(@category, @building_object, @meter), alert: 'Ошибка при удалении показания'
    end
  end

  private

  def set_category
    @category = Category.find(params[:category_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to categories_path, alert: 'Категория не найдена'
  end

  def set_building_object
    @building_object = @category.building_objects.find(params[:building_object_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to category_path(@category), alert: 'Объект не найден'
  end

  def set_meter
    @meter = @building_object.meters.find(params[:meter_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to category_building_object_path(@category, @building_object), alert: 'Счетчик не найден'
  end

  def set_reading
    @reading = @meter.readings.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to category_building_object_meter_readings_path(@category, @building_object, @meter), alert: 'Показание не найдено'
  end

  def reading_params
    params.require(:reading).permit(:value, :reading_date, :notes)
  end
end 