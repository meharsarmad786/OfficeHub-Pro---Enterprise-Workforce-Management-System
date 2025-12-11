class CreatePaySlips < ActiveRecord::Migration[7.2]
  def change
    create_table :pay_slips do |t|
      t.references :employee, null: false, foreign_key: true
      t.integer :month
      t.integer :year
      t.decimal :base_salary
      t.decimal :allowances
      t.decimal :deductions
      t.decimal :net_salary
      t.string :status
      t.datetime :generated_at

      t.timestamps
    end
  end
end
