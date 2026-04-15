Sequel.migration do
  up do
    create_table(:productos) do
      primary_key :id
      String :sku
      String :nombre
      Float :precio_unitario
      Date :created_on
      Date :updated_on
    end
  end

  down do
    drop_table(:productos)
  end
end
