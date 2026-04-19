Sequel.migration do
  up do
    create_table(:promos) do
      primary_key :id
      String :codigo
      Integer :descuento
      Date :created_on
      Date :updated_on
    end
  end

  down do
    drop_table(:promos)
  end
end
