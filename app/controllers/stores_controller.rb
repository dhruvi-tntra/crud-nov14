class StoresController < ApplicationController
  before_action :set_store, only: [:edit, :update, :show, :destroy]

  def index
    @stores = Store.all
  end

  def new
    @store = Store.new
  end

  def create
    @store = Store.new(store_params)
    if @store.save
      redirect_to root_path, notice: 'Store updated successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @store.update(store_params)
      redirect_to root_path, notice: 'Store updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show
  end

  def destroy
    @store.destroy
    redirect_to root_path, notice: 'Store deleted successfully.'
  end

  private 

  def store_params
    params.require(:store).permit(:name, :description)
  end

  def set_store
    @store = Store.find(params[:id])
  end
end
