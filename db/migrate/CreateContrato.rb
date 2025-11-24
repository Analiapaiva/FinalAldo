class CreateContratos < ActiveRecord::Migration[8.0]
  def change
    create_table :contratos do |c|
      c.references :evento, null: false, foreign_key: true
      c.string :numero_contrato, null: false
      c.decimal :monto, precision: 12, scale: 2
      c.string :estado, null: false, default: "Activo"

      c.timestamps
    end

    add_index :contratos, :numero_contrato, unique: true
  end
end
