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

ActiveRecord::Schema[8.0].define(version: 2026_12_07_172529) do
  create_table "ai_advices", force: :cascade do |t|
    t.integer "month", limit: 1, null: false
    t.integer "year", limit: 2, null: false
    t.text "prompt"
    t.text "custom_prompt"
    t.text "advice", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["year", "month"], name: "index_ai_advices_on_year_and_month"
  end

  create_table "budget_adjustments", force: :cascade do |t|
    t.integer "source_budget_id", null: false
    t.integer "destination_budget_id", null: false
    t.decimal "amount", precision: 10, scale: 2, null: false
    t.string "reason", null: false
    t.text "note"
    t.datetime "adjusted_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["destination_budget_id"], name: "index_budget_adjustments_on_destination_budget_id"
    t.index ["source_budget_id"], name: "index_budget_adjustments_on_source_budget_id"
  end

  create_table "budgets", force: :cascade do |t|
    t.integer "category_id", null: false
    t.decimal "amount", precision: 10, scale: 2, null: false
    t.integer "month", limit: 1, null: false
    t.integer "year", limit: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id", "month", "year"], name: "index_budgets_on_category_id_and_month_and_year", unique: true
    t.index ["category_id"], name: "index_budgets_on_category_id"
  end

  create_table "categories", force: :cascade do |t|
    t.integer "parent_id"
    t.string "name", limit: 100, null: false
    t.integer "category_type", limit: 1, null: false
    t.decimal "initial_budget", default: "0.0", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "initial_balance", precision: 10, scale: 2, default: "0.0", null: false
    t.index ["category_type", "name"], name: "index_categories_on_category_type_and_name", unique: true
    t.index ["parent_id"], name: "index_categories_on_parent_id"
  end

  create_table "items", force: :cascade do |t|
    t.string "name", limit: 100, null: false
    t.integer "num_of_transaction", default: 0, null: false
    t.integer "total_quantity", default: 0, null: false
    t.decimal "min_price", precision: 10, scale: 2
    t.decimal "max_price", precision: 10, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_items_on_name", unique: true
  end

  create_table "loans", force: :cascade do |t|
    t.string "lender_name", limit: 150, null: false
    t.integer "loan_type", limit: 1, null: false
    t.decimal "principal_amount", precision: 10, scale: 2, null: false
    t.date "borrowed_at", null: false
    t.date "due_date"
    t.integer "status", limit: 1, null: false
    t.text "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["loan_type", "status", "borrowed_at", "due_date"], name: "idx_on_loan_type_status_borrowed_at_due_date_5f226a1907"
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "transaction_details", force: :cascade do |t|
    t.integer "transaction_id", null: false
    t.integer "item_id"
    t.string "name", limit: 100, null: false
    t.integer "quantity", default: 0, null: false
    t.decimal "amount", precision: 10, scale: 2, null: false
    t.decimal "total_amount", precision: 10, scale: 2, null: false
    t.integer "status", limit: 1, default: 1, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_transaction_details_on_item_id"
    t.index ["transaction_id"], name: "index_transaction_details_on_transaction_id"
  end

  create_table "transactions", force: :cascade do |t|
    t.integer "category_id"
    t.decimal "total_amount", precision: 10, scale: 2, null: false
    t.date "transaction_dt", null: false
    t.boolean "is_draft", default: true, null: false
    t.integer "input_type", limit: 1
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "loan_id"
    t.integer "related_transaction_id"
    t.integer "transaction_type", default: 0, null: false
    t.index ["category_id"], name: "index_transactions_on_category_id"
    t.index ["loan_id"], name: "index_transactions_on_loan_id"
    t.index ["related_transaction_id"], name: "index_transactions_on_related_transaction_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.string "name", limit: 100
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "budget_adjustments", "budgets", column: "destination_budget_id"
  add_foreign_key "budget_adjustments", "budgets", column: "source_budget_id"
  add_foreign_key "budgets", "categories"
  add_foreign_key "categories", "categories", column: "parent_id"
  add_foreign_key "sessions", "users"
  add_foreign_key "transaction_details", "items"
  add_foreign_key "transaction_details", "transactions"
  add_foreign_key "transactions", "categories"
  add_foreign_key "transactions", "loans"
  add_foreign_key "transactions", "transactions", column: "related_transaction_id"
end
