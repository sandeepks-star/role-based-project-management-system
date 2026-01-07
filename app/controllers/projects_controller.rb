class ProjectsController < ApplicationController
  before_action :authorize_manager, only: [:new, :create]

  def index
    @projects = Project.all
    render json: @projects
  end

  def show
    @project = Project.find(params[:id])
    render json: @project
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    if @project.save
      render json: @project, status: :created
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  private

  def authorize_manager
    unless current_user.manager?
      render json: {message: "You are not authorised to create projects"}
    end
  end

  def project_params
    params.require(:project).permit(:project_name, :start_date, :end_date, :status, :assignee)
  end

end
