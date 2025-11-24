Rails.application.routes.draw do
  # Rutas para vistas index personalizadas (opcional)
  get "asignaciones/index"
  get "empleados/index"
  get "informes/index"
  get "personal/index"
  get "servicios/index"
  get "contratos/index"
  get "detalles_del_contrato/index"
  get "eventos/index"
  get "clientes/index"
  get "inicio/index"

  # Recursos RESTful
  resources :clientes
  resources :eventos
  resources :contratos
  resources :empleados
  resources :detalles_del_contrato
  resources :servicios
  resources :asignaciones
  resources :reportes, only: [:index]

  # Rutas especiales
  get "up" => "rails/health#show", as: :rails_health_check

  # Ruta raíz
  root "home#index"
end
