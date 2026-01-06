Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Auth
      post "auth/register", to: "auth#register"
      post "auth/login", to: "auth#login"



      resources :posts do
        resources :comments, only: [ :index, :create ] do
          post :like, to: "likes#toogle"
        end
        post :like, to: "likes#toggle"
      end

      resources :comments, only: [ :destroy ]
    end
  end
end
