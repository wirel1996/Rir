# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Создаем основные категории
categories = [
  { name: 'МКД', description: 'Многоквартирные жилые дома' },
  { name: 'ГСПО', description: 'Государственные социально-просветительские объекты' },
  { name: 'ПРОЧИЕ', description: 'Прочие объекты' },
  { name: 'ЧАСТНЫЙ СЕКТОР', description: 'Объекты частного сектора' }
]

categories.each do |category_attrs|
  Category.find_or_create_by!(category_attrs)
end

puts 'Созданы основные категории объектов'
