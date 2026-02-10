class CreateFinanceRecords < ActiveRecord::Migration[7.2]
  def change
    create_table :finance_records do |t|
      t.decimal :amount
      t.string :kind
      t.string :description
      t.date :date
      t.references :user, null: false, foreign_key: true
      t.references :appointment, null: false, foreign_key: true

      t.timestamps
    end
  end
end
