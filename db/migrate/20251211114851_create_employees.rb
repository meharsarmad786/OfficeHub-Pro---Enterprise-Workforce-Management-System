class CreateEmployees < ActiveRecord::Migration[7.2]
  def change
    create_table :employees do |t|
      t.references :user, null: false, foreign_key: true
      t.string :employee_id
      t.string :first_name
      t.string :last_name
      t.string :email
      t.string :phone
      t.string :department
      t.string :position
      t.date :hire_date
      t.decimal :salary
      t.string :status

      t.timestamps
    end
  end
end
