class CreateAirPorts < ActiveRecord::Migration[8.1]
  def change
    create_table :air_ports do |t|
      t.string :code
      t.string :name
      t.string :country

      t.timestamps
    end
  end
end
