class ManagersController < ApplicationController
  def show
    @manager = Manager.find(params[:id])
    @project = Project.all
  end

end
