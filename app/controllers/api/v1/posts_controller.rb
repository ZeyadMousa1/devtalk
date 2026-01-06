class Api::V1::PostsController < ApplicationController
  def index
    posts = Post.includes(:user)
    render json: posts, scope: current_user, status: :ok
  end

  def show
    post = Post.find(params[:id])
    render json: post, scope: current_user, status: :ok
  end

  def create
    post = @current_user.posts.new(post_params)
    # Post.new(post_params.merge(user_id: @current_user.id))
    if post.save
      render json: post,  status: :created
    else
      render json: { errors: post.errors.full_message }, status: :unprocessable_entity
    end
  end

  def update
    post = @current_user.posts.find(params[:id])

    if post.update(post_params)
      render json: post
    else
      render json: { errors: post.errors.full_message }, status: :unprocessable_entity
    end
  end

  def destroy
    post = @current_user.posts.find(params[:id])
    post.destroy
    head :no_content
  end

  private

  def post_params
    params.require(:post).permit(:title, :body)
  end
end
