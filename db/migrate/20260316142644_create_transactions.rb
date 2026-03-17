class CreateTransactions < ActiveRecord::Migration[7.0]
  def change
    create_table :transactions do |t|
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.string :description
      t.string :transaction_type, null: false
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end