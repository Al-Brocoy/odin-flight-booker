class Airport < ApplicationRecord
  has_many :departure_flight, foreign_key: :departure_airport, class_name: "Flight"
  has_many :arrival_flight, foreign_key: :arrival_airport, class_name: "Flight"
end
