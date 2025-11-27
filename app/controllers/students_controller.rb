class StudentsController < ApplicationController
  before_action :set_student, only: [ :edit, :update, :show, :destroy ]
  def index
    @students = Student.all
  end

  def new
    @student = Student.new
  end

  def create
    @student = Student.new(student_params)
    if @student.save
      redirect_to root_path, notice: "Student created successfully."
    else
      render :new, status: :unoticeable_entity
    end
  end

  def edit
  end

  def show
  end

  def update
    if @student.update(student_params)
      redirect_to root_path, notice: "Student updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @student.destroy
    redirect_to root_path, notice: "Student deleted successfully."
  end

  private

  def student_params
    params.require(:student).permit(:name, :surname)
  end

  def set_student
    @student = Student.find(params[:id])
  end
end
