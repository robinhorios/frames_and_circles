Rails.application.routes.draw do
  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"

  resources :frames, only: [ :show, :create, :destroy ] do
    resources :circles, only: [ :create ], controller: "frames/circles"
  end

  resources :circles, only: [ :index, :update, :destroy ]
end
