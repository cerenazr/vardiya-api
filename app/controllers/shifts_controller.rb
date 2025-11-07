class ShiftsController < ApplicationController
  before_action :authenticate_request
  before_action :set_shift, only: [:show, :update, :destroy]

  def index
    render json: Shift.all
  end

  def show
    render json: @shift
  end

  def create
    shift = Shift.new(shift_params)
    if shift.save
      render json: shift, status: :created
    else
      render json: { errors: shift.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @shift.update(shift_params)
      render json: @shift
    else
      render json: { errors: @shift.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @shift.destroy
    head :no_content
  end

  private
  def set_shift
    @shift = Shift.find(params[:id])
  end

  def shift_params
    params.require(:shift).permit(:title, :location, :starts_at, :ends_at, :notes)
  end
end

