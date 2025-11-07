class TimeOffRequestsController < ApplicationController
  before_action :authenticate_request
  before_action :set_request, only: [:show, :update, :destroy]

  def index
    q = TimeOffRequest.all
    q = q.where(user_id: params[:user_id]) if params[:user_id]
    render json: q
  end

  def show
    render json: @tor
  end

  def create
    tor = TimeOffRequest.new(tor_params)
    if tor.save
      render json: tor, status: :created
    else
      render json: { errors: tor.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @tor.update(tor_params)
      render json: @tor
    else
      render json: { errors: @tor.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @tor.destroy
    head :no_content
  end

  private
  def set_request
    @tor = TimeOffRequest.find(params[:id])
  end

  def tor_params
    params.require(:time_off_request).permit(:user_id, :start_date, :end_date, :status, :reason)
  end
end

