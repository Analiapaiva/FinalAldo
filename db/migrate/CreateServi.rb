class CreateServi < ActiveRecord::Migration[8.0]
  def change
    create_table :servicios do |c|
      c.string :nombre, null: false
      c.string :categoria
      c.text :descripcion
      c.decimal :monto_base, precision: 12, scale: 2, null: false, default: 0
      c.boolean :activo, default: true

      c.timestamps
    end
  end
end
