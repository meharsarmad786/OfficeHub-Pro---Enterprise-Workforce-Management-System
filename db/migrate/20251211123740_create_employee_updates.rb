class CreateEmployeeUpdates < ActiveRecord::Migration[7.2]
  def change
    create_table :employee_updates do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :updated_by, null: false, foreign_key: { to_table: :users }
      t.string :field_name
      t.text :old_value
      t.text :new_value
      t.string :status, default: 'pending'
      t.references :approved_by, null: true, foreign_key: { to_table: :users }
      t.datetime :approved_at
      t.text :notes

      t.timestamps
    end
    
    add_index :employee_updates, :status
  end
end
