module Api
  module V1
    class AvailabilitiesController < ApplicationController
      before_action :authorize_request

      def create
        availability = Availability.new(availability_params)
        if availability.save
          render json: availability, status: :created
        else
          render json: { errors: availability.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def availability_params
        params.require(:availability).permit(:user_id, :day_of_week, :start_time, :end_time)
      end
    end
  end
end

