Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Auth
      post "auth/register", to: "auth#register"
      post "auth/login", to: "auth#login"

      # Posts
      # resources :posts

      # Comments
      resources :posts do
        resources :comments, only: [ :index, :create ]
      end

      resources :comments, only: [ :destroy ]
    end
  end
end
