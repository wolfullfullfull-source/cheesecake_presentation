Rails.application.routes.draw do
  devise_for :users
  
  resources :tweets do
  collection do
     get :rea
     get :baked
     get :bask
     get :souffle
     get :new_york
     get :image
     get :texture
     get :cakes
  end
  resources :comments, only: [:create]

  end

  root 'tweets#image'

end

