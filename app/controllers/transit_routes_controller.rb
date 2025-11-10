class TransitRoutesController < ApplicationController
  def index
    @transit_routes = TransitRoute.includes(:transit_stops)
                                  .order(:route_number)
                                  .page(params[:page])
                                  .per(12)
  end
  
  def show
    @transit_route = TransitRoute.includes(:transit_stops).find(params[:id])
  end
end