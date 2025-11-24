class RenombrarTipoAClienteTipoEnClientes < ActiveRecord::Migration[8.0]
  def change
    rename_column :clientes, :tipo, :tipo_cliente
  end
end
