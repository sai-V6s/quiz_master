Rails.application.routes.draw do
  #プレビュー用のルート
  if Rails.env.development?
  get "quizzes/result_preview", to: "quizzes#result_preview"
  end
  root 'top#index'
  #↓topコントローラのstartアクションを実行するためのルート
  get "top/start" , to: "top#start_quiz"
  resources :terms
  resources :quizzes
  resources :descriptions
  resources :reverses
  #↓回答を受け付けるためのパスとルートを記述
  post "quizzes/answer", to: "quizzes#answer"
  #↓次の問題へ遷移するアクションを実行するためのルート
  post "quizzes/next", to: "quizzes#next"
  #↓回答結果画面へ遷移するアクションを実行するためのルート
  post "quizzes/result", to: "quizzes#result"

  #↓回答を受け付けるためのパスとルートを記述
  post "reverses/answer", to: "reverses#answer"
  #↓次の問題へ遷移するアクションを実行するためのルート
  post "reverses/next", to: "reverses#next"
  #↓回答結果画面へ遷移するアクションを実行するためのルート
  post "reverses/result", to: "reverses#result"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"



end
