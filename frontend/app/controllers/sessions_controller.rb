class SessionsController < ApplicationController
  skip_before_action :require_login

  def new
  end

  def create
    api_service = ExpenseApiService.new
    response = api_service.login(params[:username], params[:password])

    puts "API Response: #{response.inspect}"
    puts "Response Success: #{response.success?}"
    puts "Response Body: #{response.body}"

    if response.success?
      token = response.parsed_response["token"]
      puts "Token: #{token}"

      session[:auth_token] = token
      puts "Token saved in session: #{session[:auth_token]}"

      redirect_to root_path, notice: "Logged in successfully"
    else
      flash.now[:alert] = "Invalid username or password"
      render :new
    end
  end

  def destroy
    session[:auth_token] = nil
    redirect_to login_path, notice: "Logged out successfully"
  end
end
