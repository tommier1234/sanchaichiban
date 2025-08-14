# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Tag.create([
  { name: '中華料理' },
  { name: '韓国料理' },
  { name: '高級居酒屋' },
  { name: '三角地帯' },
  { name: '茶沢通り' },
  { name: '大衆居酒屋' },
  { name: '栄通り' },
  { name: '三角地帯' },
  { name: '和食' },
])
