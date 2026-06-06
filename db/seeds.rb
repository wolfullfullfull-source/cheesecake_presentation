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
  { name: 'しっとり' },
  { name: 'ねっとり' },
  { name: 'ほろほろ' },
  { name: 'シュワシュワ' },
  { name: '焼く' },
  { name: '固める' },
  { name: '蒸す' },
  { name: 'レアチーズケーキ' },
  { name: 'ベイクドチーズケーキ' },
  { name: 'スフレチーズケーキ' },
  { name: 'バスクチーズケーキ' },
  { name: 'ニューヨークチーズケーキ' }
])

User.create!(email: "wolfullfullfull@gmail.com",
             password:  "aya3tkg3",
             password_confirmation: "aya3tkg3",
             admin: true)
