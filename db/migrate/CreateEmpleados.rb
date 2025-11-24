class CreateEmpleados < ActiveRecord::Migration[8.0]
  def change
    create_table :empleados do |c|
      c.string :nombre_completo, null: false
      c.string :cargo, null: false
      c.string :telefono
      c.string :correo
      c.boolean :activo, default: true

      c.timestamps
    end
  end
end
