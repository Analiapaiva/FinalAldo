class Servicio < ApplicationRecord
  
  has_many :detalle_contratos, dependent: :destroy
  has_many :contratos, through: :detalle_contratos


  validates :nombre, presence: { message: "no puede estar en blanco" }
  validates :precio, numericality: { greater_than_or_equal_to: 0,
                                     message: "debe ser mayor o igual a 0" }
end
