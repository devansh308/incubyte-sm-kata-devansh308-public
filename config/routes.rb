Rails.application.routes.draw do
  resources :employees do
    post :calculate_salary, on: :member
  end

  namespace :metrics do
    get :salaries, to: 'salaries#show'
  end
end