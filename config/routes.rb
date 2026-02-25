Rails.application.routes.draw do
  root to: redirect("/docs/index.html")

  get "up" => "rails/health#show", as: :rails_health_check

  get "api-docs", to: redirect("/docs/index.html")
  get "openapi.yaml", to: redirect("/swagger/swagger.yaml")

  namespace :api do
    resources :provinces, only: %i[index show], param: :code do
      resources :cities, only: :index, controller: "cities"
    end

    resources :cities, only: :index, param: :code do
      resources :districts, only: :index, controller: "districts"
    end

    resources :districts, only: :index, param: :code do
      resources :villages, only: :index, controller: "villages"
    end

    resources :villages, only: :index
  end
end
