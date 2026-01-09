class ProjectsController < ApplicationController

  before_action :authorize_manager!, only: [ :create, :index ]

  before_action :check_developer_exists?, only: [:create]

  def index
    @projects = Project.all
  end

  def show
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
    @developers = Developer.all
  end

  def create
    # byebug
    return flash[:error] = "Developer not exist" unless @developer
    @project = current_user.projects.new(project_params)

    @project.valid?
    p "=" * 100
    puts @project.errors.full_messages
    p "=" * 100


    if @project.save
      redirect_to @project
    else
      render :new, status: :unprocessable_entity
    end
  end



  private

  def project_params
    params.require(:project).permit(:project_name, :start_date, :end_date, :status, developer_id: [])
  end

  def check_developer_exists?
    # Add memonization here
    dev_id = params[:project][:developer_id]
    @developer = Developer.find_by(id: dev_id)
  end

end
