class CreateEventos < ActiveRecord::Migration[8.0]
  def change
    create_table :eventos do |c|
      c.references :cliente, null: false, foreign_key: true
      c.string :nombre, null: false
      c.string :tipo_evento
      c.date :fecha_inicio
      c.date :fecha_fin
      c.string :direccion
      c.string :estado
      c.text :descripcion

      c.timestamps
    end
  end
end
