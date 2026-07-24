class CreateConsultations < ActiveRecord::Migration[8.1]
  def change
    create_table :consultations do |t|
      # t.data_type :attribute
      t.datetime :occurs_on
      t.references :doctor, foreign_key: true, null: false
      t.references :patient, foreign_key: true, null: false

      t.timestamps
    end
  end
end
