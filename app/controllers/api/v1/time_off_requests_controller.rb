module Api
  module V1
    class TimeOffRequestsController < ApplicationController
      before_action :authorize_request

      def create
        req = TimeOffRequest.new(time_off_params)
        if req.save
          render json: req, status: :created
        else
          render json: { errors: req.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def time_off_params
        params.require(:time_off_request).permit(:user_id, :start_date, :end_date, :status, :reason)
      end
    end
  end
end

