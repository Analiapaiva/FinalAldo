class Contrato < ApplicationRecord
  belongs_to :evento
  has_many :detalle_contratos, dependent: :destroy
  has_many :servicios, through: :detalle_contratos


  validates :numero_contrato, presence: { message: "no puede estar en blanco" },
                             uniqueness: { message: "ya existe" }

  validates :monto, numericality: { 
      greater_than_or_equal_to: 0,
      message: "debe ser un número mayor o igual a 0"
    }, allow_nil: true


  enum estado: {
    activo: "Activo",
    cancelado: "Cancelado",
    completado: "Completado"
  }

  validates :estado, inclusion: { 
    in: estado.values, 
    message: "%{value} no es un estado válido" 
  }
end
