class PostSerializer < ActiveModel::Serializer
  attributes :id, :title, :body, :created_at, :likes_count, :liked_by_current_user
  # :liked_by_current_user

  belongs_to :user, key: :author

  def likes_count
    object.likes.count
  end

  def liked_by_current_user
   false unless scope
   object.likes.exists?(user: scope)
  end
end
