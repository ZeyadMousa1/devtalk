class Api::V1::CommentsController < ApplicationController
  def index
    post = Post.find(params[:post_id])
    comments = post.comments.includes(:user)

    render json: comments, status: :ok
  end

  def create
    post = Post.find(params[:post_id])
    comment = post.comments.new(comment_params)
    comment.user = @current_user
    if comment.save
      render json: comment, status: :created
    else
      render json: { errors: comment.errors.full_message }, status: :unprocessable_entity
    end
  end

  def destroy
    comment = @current_user.comments.find(params[:id])
    comment.destroy
    head :no_content
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end
