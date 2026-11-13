class FlightsController < ApplicationController
  def index
    @airports= Airport.all
    @available_dates = Flight.all.map{|f| f.start_datetime.to_date}.uniq.sort
  end
end
