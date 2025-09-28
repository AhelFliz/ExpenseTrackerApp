class CreateExpenses < ActiveRecord::Migration[8.0]
  def change
    create_table :expenses do |t|
      t.references :user, null: false, foreign_key: true
      t.decimal :amount, null: false, precision: 10, scale: 2
      t.string :description, null: false
      t.string :category, null: false
      t.date :date, null: false

      t.timestamps
    end
  end
end
