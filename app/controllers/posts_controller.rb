class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy ]
  def index
    @posts = Post.all
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to root_path, notice: 'Post created successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to root_path, notice: 'Post updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @post.destroy
      redirect_to root_path, notice: 'Post deleted successfully.'
    else
      redirect_to root_path, alert: 'Failed to delete the post.'
    end
  end

  private

  def post_params
    params.require(:post).permit(:name, :details)
  end

  def set_post
    @post = Post.find(params[:id])
  end
end
