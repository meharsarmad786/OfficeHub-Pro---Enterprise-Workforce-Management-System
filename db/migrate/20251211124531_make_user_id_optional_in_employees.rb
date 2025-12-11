class MakeUserIdOptionalInEmployees < ActiveRecord::Migration[7.2]
  def change
    change_column_null :employees, :user_id, true
    remove_foreign_key :employees, :users if foreign_key_exists?(:employees, :users)
    add_foreign_key :employees, :users, on_delete: :nullify
  end
end
