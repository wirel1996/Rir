class SealsController < ApplicationController
  before_action :set_category
  before_action :set_building_object
  before_action :set_seal, only: [:show, :edit, :update, :destroy]
  before_action :set_meters, only: [:new, :edit, :create, :update]

  def index
    @seals = @building_object.seals.order(installation_date: :desc)
  end

  def show
  end

  def new
    @seal = @building_object.seals.build
  end

  def edit
  end

  def create
    @seal = @building_object.seals.build(seal_params)
    @seal.building_object = @building_object

    if @seal.save
      redirect_to category_building_object_path(@category, @building_object), notice: 'Пломба успешно добавлена.'
    else
      flash.now[:alert] = 'Ошибка при добавлении пломбы'
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @seal.update(seal_params)
      redirect_to category_building_object_path(@category, @building_object), notice: 'Пломба успешно обновлена.'
    else
      flash.now[:alert] = 'Ошибка при обновлении пломбы'
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @seal.destroy
      redirect_to category_building_object_path(@category, @building_object), notice: 'Пломба успешно удалена.'
    else
      redirect_to category_building_object_path(@category, @building_object), alert: 'Ошибка при удалении пломбы'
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

  def set_seal
    @seal = @building_object.seals.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to category_building_object_path(@category, @building_object), alert: 'Пломба не найдена'
  end

  def set_meters
    @meters = @building_object.meters.map { |m| ["#{m.model} (#{m.serial_number})", m.id] }
  end

  def seal_params
    params.require(:seal).permit(:number, :installation_date, :seal_type, :installed_by, :sealable_type, :sealable_id)
  end
end 