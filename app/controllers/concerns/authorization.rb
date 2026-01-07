module Authorization
  def authorize_manager!
    unless current_user.is_a?(manager)
      render json: {error: 'Only manager allowed'}, status: :unauthorized
    end
  end
end