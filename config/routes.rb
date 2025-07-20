Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # Root path
  root to: "home#index"
  get "home/index"  # We can remove this if applying devise

  # Asset-related
  resources :assets, only: [:index, :show] do
    collection do
      get  :import_form       # form for uploading JSON
      post :bulk_import       # bulk import action
    end
  end

  # Purchase-related
  resources :purchases, only: [:index, :create]
  get "download/:asset_id", to: "purchases#download", as: :download

  # API Namespace (Versioned, Admin)
  namespace :api do
    namespace :v1 do
      namespace :admin do
        resources :earnings, only: [:index]
      end
    end
  end
end
