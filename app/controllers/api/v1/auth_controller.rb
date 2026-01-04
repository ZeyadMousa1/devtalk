class Api::V1::AuthController < ApplicationController
  skip_before_action :authorize_request, only: [ :login, :register ]
  def register
    user = User.new(user_params)
    if user.save
      render json: {
        message: "User created successfully"
      }, status: :created

    else
      render json: {
        errors: user.errors.full_message
      }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(email: params[:email])
    if user &.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: user.id)
      render json: { token: token }, status: :ok
    else
      render json: { error: "Invalid Email or Password" }, status: :unauthorized
    end
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password)
  end
end
