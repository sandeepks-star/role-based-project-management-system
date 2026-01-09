class ApplicationController < ActionController::Base
  before_action :authorize_request

  attr_reader :current_user

  
  def authorize_request
    header = session[:token]
    # token = header&.split(' ')&.last if header

    decoded = JsonWebToken.decode(header)
    @current_user = User.find(decoded['user_id']) if decoded
    
  rescue
    render json: {error: 'Unauthorized'}, status: :unauthorized
  end

  def authorize_manager!
    unless @current_user.is_a?(Manager)
      render json: {error: 'Only manager allowed'}, status: :unauthorized
    end
  end

end
