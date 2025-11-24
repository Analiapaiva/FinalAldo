class Empleado < ApplicationRecord
  has_many :asignacion_eventos, dependent: :destroy
  has_many :eventos, through: :asignacion_eventos

  validates :nombre_completo, presence: { message: "no puede estar en blanco" }
  validates :cargo, presence: { message: "no puede estar en blanco" }
end
