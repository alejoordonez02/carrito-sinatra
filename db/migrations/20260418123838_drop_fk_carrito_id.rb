Sequel.migration do
  up do
    alter_table(:usuarios) do
      drop_foreign_key [:carrito_id]
    end
  end

  down do
    alter_table(:usuarios) do
      add_foreign_key [:carrito_id], :carritos
    end
  end
end
