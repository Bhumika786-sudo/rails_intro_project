Rails.application.routes.draw do
  root 'service_requests#index'
  
  get 'about', to: 'pages#about'
  
  resources :service_requests, only: [:index, :show] do
    collection do
      get 'search'
    end
  end
  
  resources :transit_routes, only: [:index, :show]
  
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
