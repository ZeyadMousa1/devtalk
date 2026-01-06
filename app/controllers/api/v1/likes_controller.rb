class Api::V1::LikesController < ApplicationController
  def toggle
    post = Post.find(params[:post_id])
    like = Like.find_by(user: current_user, post: post)

    if like
      like.destroy
      render json: { liked: false }
    else
      Like.create!(user: current_user, post: post)
      render json: { liked: true }
    end
  end
end
