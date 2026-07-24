class CreateInterns < ActiveRecord::Migration[8.1]
  def change
    create_table :interns do |t|
      # t.data_type :attribute
      t.string :first_name
      t.string :last_name
      # to add a foreign_key
      # null: false -> an intern HAS TO have a doctor
      t.references :doctor, foreign_key: true, null: false

      t.timestamps
    end
  end
end
