Rails.application.routes.draw do
  get "admin/index"
  scope "(:locale)", locale: /ru|en/ do
    root "pages#home"

    devise_for :users

    resources :questions
    
    resources :questions, only: [:index, :show]

    resources :users do
      patch :update_by_email, on: :collection
    end

    
    
    get "/today_news", to: "pages#today_news"
    get "/world_news", to: "pages#world_news"
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
