class Cliente < ApplicationRecord
  # Relaciones
  has_many :eventos, dependent: :destroy
  has_many :contratos, through: :eventos

  # Validaciones
  validates :nombre, presence: { message: "no puede estar en blanco" }
  validates :tipo_cliente, presence: { message: "no puede estar en blanco" }
  validates :telefono, presence: { message: "no puede estar en blanco" }

  validates :correo, format: { 
      with: URI::MailTo::EMAIL_REGEXP, 
      message: "no tiene un formato válido" 
    }, allow_blank: true

  validates :direccion, presence: { message: "no puede estar en blanco" }
end
