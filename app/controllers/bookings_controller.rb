class BookingsController < ApplicationController
  def show
  end

  def new
    @flight = Flight.find(params[:flight_id])
    @booking = Booking.new(flight: @flight)
    @passenger_count = params[:num_tickets].to_i

    @passenger_count.times do
      @booking.passengers.build
    end
    Rails.logger.debug "Passenger count: #{@passenger_count}"
Rails.logger.debug "Built passengers: #{@booking.passengers.size}"
  end

  def create
  end
end
