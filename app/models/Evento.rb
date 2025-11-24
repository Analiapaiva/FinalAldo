class Evento < ApplicationRecord
  has_many :asignacion_eventos, dependent: :destroy
  has_many :empleados, through: :asignacion_eventos

  validates :nombre, presence: { message: "no puede estar en blanco" }
  validates :fecha, presence: { message: "no puede estar en blanco" }
end

