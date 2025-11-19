class UsersController < ApplicationController
  before_action :set_user, only: [:edit, :update, :destroy]
  def index
    @users = User.all
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to root_path, notice: 'User created successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # @user = User.find(params[:id])
  end

  def update
    # @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to root_path, notice: 'User updated succesfully.'
    else 
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    # @user = User
    if @user.destroy
      redirect_to root_path, notice: 'User deleted successfully.'
    else
      redirect_to root_path, alert: 'Failed to delete user.'
    end
  end

  private 

  def user_params
    params.require(:user).permit(:name, :age, :email)
  end

  def set_user
    @user = User.find(params[:id])
  end
  
end
