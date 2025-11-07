class AvailabilitiesController < ApplicationController
  before_action :authenticate_request
  before_action :set_availability, only: [:show, :update, :destroy]

  def index
    q = Availability.all
    q = q.where(user_id: params[:user_id]) if params[:user_id]
    render json: q
  end

  def show
    render json: @availability
  end

  def create
    a = Availability.new(availability_params)
    if a.save
      render json: a, status: :created
    else
      render json: { errors: a.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @availability.update(availability_params)
      render json: @availability
    else
      render json: { errors: @availability.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @availability.destroy
    head :no_content
  end

  private
  def set_availability
    @availability = Availability.find(params[:id])
  end

  def availability_params
    params.require(:availability).permit(:user_id, :day_of_week, :start_time, :end_time)
  end
end

