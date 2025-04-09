class MetersController < ApplicationController
  before_action :set_category
  before_action :set_building_object
  before_action :set_meter, only: [:show, :edit, :update, :destroy]
  before_action :set_existing_models, only: [:new, :edit, :create, :update]

  def index
    @meters = @building_object.meters.order(created_at: :desc)
  end

  def show
  end

  def new
    @meter = @building_object.meters.build
  end

  def edit
  end

  def create
    @meter = @building_object.meters.build(meter_params)

    if @meter.save
      redirect_to category_building_object_path(@category, @building_object), notice: 'Прибор учета успешно добавлен.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @meter.update(meter_params)
      redirect_to category_building_object_path(@category, @building_object), notice: 'Прибор учета успешно обновлен.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @meter.destroy
    redirect_to category_building_object_path(@category, @building_object), notice: 'Прибор учета успешно удален.'
  end

  private

  def set_category
    @category = Category.find(params[:category_id])
  end

  def set_building_object
    @building_object = @category.building_objects.find(params[:building_object_id])
  end

  def set_meter
    @meter = @building_object.meters.find(params[:id])
  end

  def set_existing_models
    @existing_models = Meter.distinct.pluck(:model).reject(&:blank?).sort
  end

  def meter_params
    params.require(:meter).permit(:model, :meter_type, :serial_number, :verification_date, :next_verification_date, :status, :notes)
  end
end 