Rails.application.routes.draw do
  resources :players
  resources :matches, only: [:index, :new, :create, :destroy, :show]
  get 'leaderboard', to: 'leaderboard#index'
  root 'leaderboard#index'
end
