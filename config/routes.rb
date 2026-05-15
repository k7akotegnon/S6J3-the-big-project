Rails.application.routes.draw do
  get "cities/show"
  root "gossips#index"

  # Génère les 7 routes CRUD pour les potins
  resources :gossips

  # Routes pour les utilisateurs et les villes (uniquement l'affichage pour le moment)
  resources :users, only: [ :show ]
  resources :cities, only: [ :show ]

  # Tes pages statiques
  get "/team", to: "static_pages#team"
  get "/contact", to: "static_pages#contact"
  get "/welcome/:first_name", to: "static_pages#welcome"
end
