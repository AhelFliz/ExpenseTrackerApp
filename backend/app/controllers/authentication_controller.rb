class AuthenticationController < ApplicationController
  skip_before_action :authenticate, only: %i[register login]

  def register
    user = User.new(register_params)
    if user.save
      token = JsonWebToken.encode(user_id: user.id)
      render json: {
        token: token,
        user: {
          id: user.id,
          username: user.username
        }
      }
    else
      render json: { errors: user.errors.full_message }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(username: params[:username])
    if user&.authenticate(params[:password])
      token = JsonWebToken.encode({ user_id: user.id })
      render json: { token: token }, status: :ok
    else
      render json: { errors: 'Invalid credentials' }, status: :unauthorized
    end
  end

  private

  def login_params
    params.permit(:username, :password)
  end

  def register_params
    params.require(:user).permit(:username, :password)
  end
end
