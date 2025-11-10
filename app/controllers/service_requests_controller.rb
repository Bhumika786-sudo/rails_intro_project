class ServiceRequestsController < ApplicationController
  def index
    @service_requests = ServiceRequest.includes(:feedbacks)
                                     .order(date_created: :desc)
                                     .page(params[:page])
                                     .per(15)
  end
  
  def show
    @service_request = ServiceRequest.includes(:feedbacks).find(params[:id])
  end
  
  def search
    if params[:query].present?
      @service_requests = ServiceRequest.where("request_type LIKE ? OR address LIKE ? OR ward LIKE ?", 
                                               "%#{params[:query]}%", 
                                               "%#{params[:query]}%", 
                                               "%#{params[:query]}%")
                                       .order(date_created: :desc)
                                       .page(params[:page])
                                       .per(15)
    else
      @service_requests = ServiceRequest.order(date_created: :desc)
                                       .page(params[:page])
                                       .per(15)
    end
    render :index
  end
end