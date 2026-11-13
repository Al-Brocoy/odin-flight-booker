# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

[
  { code: "MNL", name: "Manila" },
  { code: "CEB", name: "Cebu" },
  { code: "TAC", name: "Tacloban" },
  { code: "DAV", name: "Davao" },
  { code: "ORM", name: "Ormoc" },
  { code: "PAL", name: "Palompon" }
].each do |airport|
  Airport.find_or_create_by!(code: airport[:code]) do |record|
    record.name = airport[:name]
  end
end

airports = Airport.all.index_by(&:code)
flights = [
  {
    departure_airport: airports["MNL"],
    arrival_airport: airports["CEB"],
    start_datetime: Time.zone.local(2026, 12, 15, 8, 30),
    duration: 90
  },
  {
    departure_airport: airports["CEB"],
    arrival_airport: airports["MNL"],
    start_datetime: Time.zone.local(2026, 12, 15, 11, 0),
    duration: 90
  },
  {
    departure_airport: airports["MNL"],
    arrival_airport: airports["CEB"],
    start_datetime: Time.zone.local(2026, 12, 16, 7, 15),
    duration: 90
  },
  {
    departure_airport: airports["CEB"],
    arrival_airport: airports["TAC"],
    start_datetime: Time.zone.local(2026, 12, 16, 13, 45),
    duration: 55
  },
  {
    departure_airport: airports["MNL"],
    arrival_airport: airports["DAV"],
    start_datetime: Time.zone.local(2026, 12, 17, 9, 0),
    duration: 130
  },
  {
    departure_airport: airports["DAV"],
    arrival_airport: airports["CEB"],
    start_datetime: Time.zone.local(2026, 12, 17, 15, 30),
    duration: 75
  },
  {
    departure_airport: airports["CEB"],
    arrival_airport: airports["MNL"],
    start_datetime: Time.zone.local(2026, 12, 15, 17, 45),
    duration: 90
  },
  {
    departure_airport: airports["CEB"],
    arrival_airport: airports["MNL"],
    start_datetime: Time.zone.local(2026, 12, 15, 11, 0),
    duration: 90
  },
  {
    departure_airport: airports["MNL"],
    arrival_airport: airports["CEB"],
    start_datetime: Time.zone.local(2026, 12, 16, 7, 15),
    duration: 90
  }
]

flights.each do |flight|
  Flight.find_or_create_by!(
    departure_airport: flight[:departure_airport],
    arrival_airport: flight[:arrival_airport],
    start_datetime: flight[:start_datetime]
  ) do |record|
    record.duration = flight[:duration]
  end
end