Sequel.migration do
  up do
    add_column :usuarios, :dni, String
  end

  down do
    drop_column :usuarios, :dni
  end
end
