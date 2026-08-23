Rails.application.routes.draw do
  root "books#index"

  resources :books, only: [:index, :show]

  get "cart", to: "cart#show", as: :cart

  post "cart_items", to: "cart_items#create", as: :cart_items
  delete "cart_items/:book_id", to: "cart_items#destroy", as: :cart_item

  get "checkout/new", to: "checkout#new", as: :new_checkout
  post "checkout", to: "checkout#create", as: :checkout
  get "checkout/confirmation", to: "checkout#confirmation", as: :checkout_confirmation

  get "up" => "rails/health#show", as: :rails_health_check
end
