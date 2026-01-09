class AuthenticationController < ApplicationController
  skip_before_action :verify_authenticity_token
  skip_before_action :authorize_request,only: [:login]

  def new
  end

  def login
    @user = User.find_by(email: params[:email])

    if @user&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: @user.id)
      time = Time.now + 24.hours.to_i
      session[:token] = token
      redirect_to projects_path
    else
      render json: { error: 'unauthorized' }, status: :unauthorized
    end
  end

  def destroy
    redirect_to root_path
  end

end
