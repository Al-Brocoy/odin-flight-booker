class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "AirPort"
  belongs_to :arrival_airport, class_name: "AirPort"
end
