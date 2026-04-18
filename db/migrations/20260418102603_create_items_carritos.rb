Sequel.migration do
  up do
    create_table(:items_carrito) do
      primary_key :id
      Integer :carrito_id
      Integer :producto_id
      Integer :cantidad
    end
  end

  down do
    drop_table(:items_carrito)
  end
end
