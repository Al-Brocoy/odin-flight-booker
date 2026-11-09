# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

AirPort.create!([
  {
    code:"MNL",
    name:"Manila",
    country:"Philippines"
  },
  {
    code:"CEB",
    name:"Cebu",
    country:"Philippines",
    
  },
  {
    code:"TAC",
    name:"Tacloban",
    country:"Philippines"
  },
  {
    code:"Dav",
    name:"Davao",
    country:"Philippines"
  },
  {
    code:"ORM",
    name:"Ormoc",
    country:"Philippines"
  },
  {
    code:"Pal",
    name:"Palompon",
    country:"Philippines"
  }
])
puts "Created 6 Airports"