class ObjectInfosController < ApplicationController
  before_action :set_category
  before_action :set_building_object
  before_action :set_object_info, only: [:edit, :update, :destroy]
  
  def new
    @object_info = @building_object.build_object_info
  end
  
  def create
    @object_info = @building_object.build_object_info(object_info_params)
    @object_info.identifier ||= "OBJ-#{Time.current.to_i}" # Генерируем уникальный идентификатор, если он не указан
    
    if @object_info.save
      redirect_to category_building_object_path(@category, @building_object), 
                  notice: 'Информация об объекте успешно добавлена'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @object_info.update(object_info_params)
      redirect_to category_building_object_path(@category, @building_object), 
                  notice: 'Информация об объекте успешно обновлена'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @object_info.destroy
    redirect_to category_building_object_path(@category, @building_object), 
                notice: 'Информация об объекте успешно удалена'
  end
  
  private
  
  def set_category
    @category = Category.find(params[:category_id])
  end
  
  def set_building_object
    @building_object = @category.building_objects.find(params[:building_object_id])
  end
  
  def set_object_info
    @object_info = @building_object.object_info
  end
  
  def object_info_params
    params.require(:object_info).permit(:identifier, :address, :area, :year_built, :status, :additional_info)
  end
end 