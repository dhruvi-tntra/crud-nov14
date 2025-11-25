class ArticlesController < ApplicationController
  before_action :set_article, only: [:edit, :update, :show, :destroy]
  
  def index
    @articles = Article.all
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(article_params)
    if @article.save
      redirect_to root_path, notice: 'Article created successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @article.update(article_params)
      redirect_to root_path, notice: "Article updated succesfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show
  end

  def destroy
    @article.destroy
    redirect_to root_path, notice: 'Article destroyed successfully.'
  end

  private 

  def article_params
    params.require(:article).permit(:name, :description)
  end

  def set_article
    @article = Article.find(params[:id])
  end
end
