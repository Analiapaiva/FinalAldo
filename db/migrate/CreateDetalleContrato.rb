class CreateDetalleContratos < ActiveRecord::Migration[8.0]
  def change
    create_table :detalle_contratos do |c|
      c.references :contrato, null: false, foreign_key: true
      c.references :servicio, null: false, foreign_key: true

      c.integer :cantidad, null: false, default: 1
      c.decimal :precio_unitario, precision: 12, scale: 2, null: false, default: 0
      c.decimal :subtotal, precision: 12, scale: 2, null: false, default: 0
      c.string :notas

      c.timestamps
    end
  end
end
