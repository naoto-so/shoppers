Rails.application.routes.draw do
  devise_for :users

  root to: 'items#index'

  resources :items, only: [:index, :show]

  resources :orders, only: [:index, :new, :create, :show]

  namespace :admin do
    resources :items, only: [:index, :new, :create, :edit, :update, :destroy]
    resources :orders, only: [:index, :show]
  end
end