Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  # Item endpoints
  resources :items, only: [:index, :show] do
    member do
      get :history       # GET /items/:id/history
      post :scrape, to: "items#scrape_single"  # POST /items/:id/scrape
    end

    collection do
      post :scrape       # POST /items/scrape
    end
  end

  # Alerts endpoint
  get "alerts", to: "items#alerts"
end
