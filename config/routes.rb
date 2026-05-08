Rails.application.routes.draw do
  namespace :admin do
    get "dashboard/index"
  end
  get "dashboard/index"
  get "home/index"
  devise_for :users

  # The new dashboard route
  get "dashboard", to: "dashboard#index"

 # A route specifically for editing, updating, and deleting a booking
  resources :bookings, only: [:edit, :update, :destroy]
  
  get "up" => "rails/health#show", as: :rails_health_check

  resources :rooms, only: [:index, :show] do
    resources :bookings, only: [:new, :create]
  end

  namespace :admin do
    get "dashboard", to: "dashboard#index"
    root to: "dashboard#index"
    resources :bookings, only: [:destroy]
  end

  
  # Defines the root path route ("/")
  # root "posts#index"
  root "home#index"
end
