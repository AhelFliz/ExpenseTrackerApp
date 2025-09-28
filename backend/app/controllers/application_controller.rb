class ApplicationController < ActionController::API
  before_action :authenticate

  private

  def authenticate
    token = bearer_token
    payload = JsonWebToken.decode(token)
    return render json: { error: 'Unauthorized' }, status: :unauthorized if payload.nil?

    @current_user = User.find_by(id: payload[:user_id])
    return render json: { error: 'Unauthorized' }, status: :unauthorized if @current_user.nil?
  end

  def current_user
    @current_user
  end

  def bearer_token
    auth =  request.get_header('HTTP_AUTHORIZATION') || request.header['Authorization']
    return nil if auth.blank?
    auth[/\ABearer\s+(.+)\z/i, 1]&.strip
  end
end
