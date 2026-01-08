class UsersController < ApplicationController

  skip_before_action :verify_authenticity_token

  before_action :authorize_request, except: [:create]


  def show
    render json: @user
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to @user
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :type)
  end

end
