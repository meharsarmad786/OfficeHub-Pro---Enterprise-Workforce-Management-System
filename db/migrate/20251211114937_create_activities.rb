class CreateActivities < ActiveRecord::Migration[7.2]
  def change
    create_table :activities do |t|
      t.references :employee, null: false, foreign_key: true
      t.string :activity_type
      t.text :description
      t.datetime :activity_date

      t.timestamps
    end
  end
end
