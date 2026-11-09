class Flight < ApplicationRecord
  belongs_to :departur_airport
  belongs_to :arrival_airport
end
