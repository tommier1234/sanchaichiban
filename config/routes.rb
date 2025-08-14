Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [:show]
  resources :tweets do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
  end
  get "up" => "rails/health#show", as: :rails_health_check
  root "tweets#index"
end