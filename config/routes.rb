Rails.application.routes.draw do
  devise_for :users, skip: [:registrations]
  
  # Admin user management
  namespace :admin do
    resources :users
  end
  
  # Root route - welcome page
  root "welcome#index"
  get "welcome", to: "welcome#index", as: :welcome
  
  # Dashboard
  get "dashboard", to: "dashboard#index", as: :dashboard
  
  # Attendances
  resources :attendances, only: [:index, :show, :update] do
    collection do
      post :check_in
      post :check_out
    end
  end
  
  # Pay Slips
  resources :pay_slips, only: [:index, :show]
  
  # Activities
  resources :activities, only: [:index, :new, :create, :show]
  
  # Employees
  resources :employees, except: [:destroy] do
    member do
      patch :terminate
    end
  end
  
  # Profiles
  resource :profile, only: [:show, :edit, :update], controller: 'profiles'
  
  # Employee Updates (Admin approval)
  resources :employee_updates, only: [:index] do
    member do
      post :approve
      post :reject
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
