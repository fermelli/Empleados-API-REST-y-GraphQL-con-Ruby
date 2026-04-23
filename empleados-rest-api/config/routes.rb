Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  resources :empleados, except: [:new, :edit] do
    member do
      patch :reactivar
    end
  end
end
