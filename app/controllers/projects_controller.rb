class ProjectsController < ApplicationController
  before_action :set_project, only: [:edit, :update, :show, :destroy]
  def index
    @projects = Project.all
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    if @project.save
      redirect_to root_path, notice: 'Project created successfully'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @project.update(project_params)
    if @project.save
      redirect_to root_path, notice: 'Project updated successfully'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show
  end

  def destroy
    @project.destroy
    redirect_to root_path, notice: 'Project deleted successfully'
  end

  private

    def project_params
      params.require(:project).permit(:name, :description)
    end

    def set_project
      @project = Project.find(params[:id])
    end
end
