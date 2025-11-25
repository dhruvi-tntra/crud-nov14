class BooksController < ApplicationController
  before_action :set_book, only: [:edit, :update, :show, :destroy]

  def index
    @books = Book.all
  end

  def new
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to root_path, notice: 'Book created successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end
  def show
  end
  def update
    if @book.update(book_params)
      redirect_to root_path, notice: 'Book updated successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @book.destroy
    redirect_to root_path, notice: 'Book deleted succssfully.'
  end

  private 

  def book_params
    params.require(:book).permit(:name, :description)
  end

  def set_book
    @book = Book.find(params[:id])
  end
end
