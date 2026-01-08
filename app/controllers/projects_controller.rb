class ProjectsController < ApplicationController

  skip_before_action :verify_authenticity_token

  before_action :authorize_manager!, only: [ :create ]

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

  def project_params
    params.require(:project).permit(:project_name, :start_date, :end_date, :status, :assignee)
  end

end
