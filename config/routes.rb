Rails.application.routes.draw do
  namespace :api do
    get :health, to: proc {
      [200, { "Content-Type" => "application/json" }, [{ ok: true }.to_json]]
    }
    
    namespace :v1 do
      post 'auth/register', to: 'auth#register'
      post 'auth/login',    to: 'auth#login'

      resources :shifts, only: [:index, :create]
      resources :availabilities, only: [:create]
      resources :time_off_requests, only: [:create]
    end
  end
end
