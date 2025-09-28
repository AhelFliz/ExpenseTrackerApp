class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  before_action :require_login

  private

  def current_token
    session[:auth_token]
  end

  def api_service
    @api_service ||= ExpenseApiService.new(current_token)
  end

  def require_login
    redirect_to login_path unless current_token
  end
end
