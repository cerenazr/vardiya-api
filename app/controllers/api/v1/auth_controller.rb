module Api
  module V1
    class AuthController < ApplicationController
      skip_before_action :authorize_request, only: [:register, :login]

      def register
        user = User.new(user_params)
        unless %w[admin employee].include?(user.role)
          return render json: { error: "role must be admin|employee" }, status: :unprocessable_entity
        end
        if user.save
          render json: { id: user.id, email: user.email }, status: :created
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def login
        user = User.find_by(email: params[:email])
        if user&.authenticate(params[:password])
          token = JsonWebToken.encode({ user_id: user.id })
          render json: { token:, email: user.email, role: user.role }, status: :ok
        else
          render json: { error: "Invalid email or password" }, status: :unauthorized
        end
      end

      def me
        render json: { id: current_user.id, email: current_user.email, full_name: current_user.full_name, role: current_user.role }
      end

      private
      def user_params
        params.require(:user).permit(:full_name, :email, :password, :role)
      end
    end
  end
end
