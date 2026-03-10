class CreateRegistrations < ActiveRecord::Migration[8.0]
  def change
    create_table :registrations do |t|
      t.string :name
      t.date :birthdate
      t.string :email
      t.string :street
      t.string :number
      t.string :cep
      t.string :city
      t.string :state
      t.string :phone
      t.string :mobile
      t.integer :current_step

      t.timestamps
    end
  end
end
