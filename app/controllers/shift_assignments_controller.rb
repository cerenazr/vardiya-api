class ShiftAssignmentsController < ApplicationController
  before_action :authenticate_request

  def index
    render json: ShiftAssignment.includes(:user, :shift).all
  end

  def create
    sa = ShiftAssignment.new(shift_assignment_params)
    if sa.save
      render json: sa, status: :created
    else
      render json: { errors: sa.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    sa = ShiftAssignment.find_by(user_id: params[:user_id], shift_id: params[:shift_id]) ||
         ShiftAssignment.find(params[:id])
    sa.destroy
    head :no_content
  end

  private
  def shift_assignment_params
    params.require(:shift_assignment).permit(:user_id, :shift_id, :assigned_by_id)
  end
end

