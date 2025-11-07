module Api
  module V1
    class ShiftsController < ApplicationController
      before_action :authorize_request

      def index
        render json: Shift.order(starts_at: :desc), status: :ok
      end

      def create
        shift = Shift.new(shift_params)
        if shift.save
          render json: shift, status: :created
        else
          render json: { errors: shift.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def shift_params
        params.require(:shift).permit(:title, :location, :starts_at, :ends_at, :notes)
      end
    end
  end
end

