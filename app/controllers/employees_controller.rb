class EmployeesController < ApplicationController
  before_action :set_employee, only: [:edit, :update, :show, :destroy]
  
  def index
    @employees = Employee.all
  end

  def new
    @employee = Employee.new
  end

  def create
    @employee = Employee.new(employee_params)
    if @employee.save
      redirect_to root_path, notice: "Employee created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update 
    if @employee.update(employee_params)
      redirect_to root_path, notice: 'Employee updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show
  end

  def destroy
    if @employee.destroy
      redirect_to root_path, notice: 'Employee deleted succesfully'
    else
      redirect_to root_path, notice: 'Employee failed to be deleted' 
    end
  end

  private

  def employee_params
    params.require(:employee).permit(:name, :email)
  end

  def set_employee
    @employee = Employee.find(params[:id])
  end
end
