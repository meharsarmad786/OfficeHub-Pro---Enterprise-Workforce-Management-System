# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_12_11_124531) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "activities", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.string "activity_type"
    t.text "description"
    t.datetime "activity_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_activities_on_employee_id"
  end

  create_table "attendances", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.datetime "check_in"
    t.datetime "check_out"
    t.date "date"
    t.string "status"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_attendances_on_employee_id"
  end

  create_table "employee_updates", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.bigint "updated_by_id", null: false
    t.string "field_name"
    t.text "old_value"
    t.text "new_value"
    t.string "status", default: "pending"
    t.bigint "approved_by_id"
    t.datetime "approved_at"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["approved_by_id"], name: "index_employee_updates_on_approved_by_id"
    t.index ["employee_id"], name: "index_employee_updates_on_employee_id"
    t.index ["status"], name: "index_employee_updates_on_status"
    t.index ["updated_by_id"], name: "index_employee_updates_on_updated_by_id"
  end

  create_table "employees", force: :cascade do |t|
    t.bigint "user_id"
    t.string "employee_id"
    t.string "first_name"
    t.string "last_name"
    t.string "email"
    t.string "phone"
    t.string "department"
    t.string "position"
    t.date "hire_date"
    t.decimal "salary"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_employees_on_user_id"
  end

  create_table "pay_slips", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.integer "month"
    t.integer "year"
    t.decimal "base_salary"
    t.decimal "allowances"
    t.decimal "deductions"
    t.decimal "net_salary"
    t.string "status"
    t.datetime "generated_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_pay_slips_on_employee_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "role", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "activities", "employees"
  add_foreign_key "attendances", "employees"
  add_foreign_key "employee_updates", "employees"
  add_foreign_key "employee_updates", "users", column: "approved_by_id"
  add_foreign_key "employee_updates", "users", column: "updated_by_id"
  add_foreign_key "employees", "users", on_delete: :nullify
  add_foreign_key "pay_slips", "employees"
end
