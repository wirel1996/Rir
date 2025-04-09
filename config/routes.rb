Rails.application.routes.draw do
  # Defines the root path route ("/")
  root "categories#index"

  resources :categories do
    resources :building_objects do
      collection do
        post :import_excel
      end
      resources :object_infos
      resources :meters do
        resources :readings do
          member do
            patch :accept
            patch :reject
          end
        end
      end
      resources :seals
    end
  end

  resources :organizations

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "posts#index"
end
