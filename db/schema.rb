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

ActiveRecord::Schema[7.0].define(version: 2023_10_26_051386) do
  create_table "accesses", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.string "name"
    t.integer "parent_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "audits", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.integer "auditable_id"
    t.string "auditable_type"
    t.integer "associated_id"
    t.string "associated_type"
    t.integer "user_id"
    t.string "user_type"
    t.string "username"
    t.string "action"
    t.text "audited_changes"
    t.integer "version", default: 0
    t.string "comment"
    t.string "remote_address"
    t.string "request_uuid"
    t.datetime "created_at"
    t.index ["associated_type", "associated_id"], name: "associated_index"
    t.index ["auditable_type", "auditable_id", "version"], name: "auditable_index"
    t.index ["created_at"], name: "index_audits_on_created_at"
    t.index ["request_uuid"], name: "index_audits_on_request_uuid"
    t.index ["user_id", "user_type"], name: "user_index"
  end

  create_table "countries", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.string "name"
    t.string "short_name"
    t.string "address"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "customers", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "country_id"
    t.string "num_doc"
    t.string "name"
    t.string "address"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["country_id"], name: "fk_rails_595506fbcf"
  end

  create_table "lab_category_detail_types", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.string "name"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lab_category_details", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "lab_category_detail_type_id"
    t.string "name"
    t.integer "num_pos"
    t.integer "is_blur"
    t.text "blur_calculation", size: :long
    t.integer "has_patron"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lab_category_detail_type_id"], name: "fk_rails_adf3c14697"
  end

  create_table "lab_category_sub_detail_options", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "lab_category_sub_detail_id"
    t.string "name"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lab_category_sub_detail_id"], name: "fk_rails_40db639b5b"
  end

  create_table "lab_category_sub_detail_types", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.string "name"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lab_category_sub_details", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "lab_category_detail_id"
    t.bigint "lab_category_sub_detail_type_id"
    t.string "name"
    t.integer "num_pos"
    t.integer "is_required"
    t.integer "is_blocked"
    t.integer "is_blur"
    t.integer "is_reuse"
    t.string "reuse_value"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lab_category_detail_id"], name: "fk_rails_700559dd98"
    t.index ["lab_category_sub_detail_type_id"], name: "fk_rails_54c55ff51f"
  end

  create_table "lab_detail_types", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.string "name"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lab_details", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "lab_id"
    t.bigint "lab_detail_type_id"
    t.bigint "user_id"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lab_detail_type_id"], name: "fk_rails_1e58b955fd"
    t.index ["lab_id"], name: "fk_rails_9bfa182754"
  end

  create_table "lab_sub_details", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "lab_detail_id"
    t.bigint "lab_category_sub_detail_id"
    t.string "name"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lab_category_sub_detail_id"], name: "fk_rails_2aa149908b"
    t.index ["lab_detail_id"], name: "fk_rails_c6d0d06bf3"
  end

  create_table "labs", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "lab_category_detail_id"
    t.date "date_rehearsal"
    t.bigint "user_id"
    t.bigint "validate_user_id"
    t.integer "state"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lab_category_detail_id"], name: "fk_rails_445ec788ec"
  end

  create_table "profile_accesses", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "access_id"
    t.bigint "profile_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["access_id"], name: "fk_rails_7a9c39b6a9"
    t.index ["profile_id"], name: "fk_rails_bac9a50fe4"
  end

  create_table "profiles", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "supervisors", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.integer "country_id"
    t.string "num_doc"
    t.string "name"
    t.string "lastname"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "user_customers", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "customer_id"
    t.bigint "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "fk_rails_c50b290356"
    t.index ["user_id"], name: "fk_rails_52f4ac6e57"
  end

  create_table "user_supervisors", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.bigint "supervisor_id"
    t.bigint "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_spanish_ci", force: :cascade do |t|
    t.string "num_doc"
    t.string "username"
    t.string "name"
    t.string "lastname1"
    t.string "lastname2"
    t.string "cellphone"
    t.string "email"
    t.string "real_password"
    t.string "hashed_password"
    t.string "salt"
    t.bigint "profile_id"
    t.string "customer_id"
    t.string "supervisor_id"
    t.string "country_id"
    t.string "password_reset_token"
    t.datetime "password_reset_token_date"
    t.datetime "password_reset_change_date"
    t.datetime "password_expires_after"
    t.string "authentication_token"
    t.datetime "last_signed_in_on"
    t.datetime "signed_up_on"
    t.integer "state"
    t.integer "deleted"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "avatar"
    t.index ["profile_id"], name: "fk_rails_a8794354f0"
  end

  add_foreign_key "customers", "countries"
  add_foreign_key "lab_category_details", "lab_category_detail_types"
  add_foreign_key "lab_category_sub_detail_options", "lab_category_sub_details"
  add_foreign_key "lab_category_sub_details", "lab_category_details"
  add_foreign_key "lab_category_sub_details", "lab_category_sub_detail_types"
  add_foreign_key "lab_details", "lab_detail_types"
  add_foreign_key "lab_details", "labs"
  add_foreign_key "lab_sub_details", "lab_category_sub_details"
  add_foreign_key "lab_sub_details", "lab_details"
  add_foreign_key "labs", "lab_category_details"
  add_foreign_key "profile_accesses", "accesses"
  add_foreign_key "profile_accesses", "profiles"
  add_foreign_key "user_customers", "customers"
  add_foreign_key "user_customers", "users"
  add_foreign_key "users", "profiles"
end
