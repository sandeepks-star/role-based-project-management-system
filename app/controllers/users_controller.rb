class UsersController < ApplicationController

  skip_before_action :verify_authenticity_token

  before_action :authorize_request, except: :create
  before_action :set_user, except: %i[ create index]

  def index
    @users = User.where(type:params[:type])
    render json: @users
  end

  def show
    @user = User.find(params[:id])
    render json: @user
  end

  def new
    @user = User.new
    @user.type = params[:type]
  end

  def create
    @user = User.new(user_params)
    if @user.save
      render json: @user, status: :created, location: @user
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @user.update(user_params)
      render json: @user
    else
      render json: {errors: @user.errors.full_messages}, status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.destroy
  end

  private

  def set_user
    @user = @user.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: {errors: 'User not found'}, status: :not_found
  end

  def user_params
    params.require(:user).permit(:name, :email, :password_digest, :type)
  end

end
