  class FlightsController < ApplicationController
    def index
      @airports= Airport.all
      @available_dates = Flight.all.map{|f| f.start_datetime.to_date}.uniq.sort

    
      if(params[:date])
        @arr = Airport.find_by(code:params[:arrival_code])
        @dep = Airport.find_by(code:params[:departure_code])
        @date = Date.parse(params[:date])
        @results = Flight.where(arrival_airport:@arr, departure_airport:@dep,start_datetime:@date.all_day)  
        @num_tickets = params[:num_tickets]
      end
    end

    def new 

    end
  end
