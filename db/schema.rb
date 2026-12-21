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

ActiveRecord::Schema[8.1].define(version: 2026_12_21_120100) do
  create_table "brands", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name"
    t.boolean "active"
    t.string "hash_name"
    t.string "country"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["hash_name"], name: "index_brands_on_hash_name", unique: true
  end

  create_table "calibers", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.boolean "active"
    t.string "hash_name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["hash_name"], name: "index_calibers_on_hash_name", unique: true
  end

  create_table "class_groups", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.integer "capacity", null: false
    t.integer "period", null: false
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_class_groups_on_course_id"
  end

  create_table "courses", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "title", null: false
    t.string "sub_title", null: false
    t.date "start_date", null: false
    t.date "end_date", null: false
    t.integer "student_capacity", null: false
    t.integer "status", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "max_grade", precision: 5, scale: 2, default: "10.0", null: false
  end

  create_table "enrollments", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "student_id", null: false
    t.bigint "class_group_id", null: false
    t.decimal "grade", precision: 5, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["class_group_id"], name: "index_enrollments_on_class_group_id"
    t.index ["student_id", "class_group_id"], name: "index_enrollments_on_student_id_and_class_group_id", unique: true
    t.index ["student_id"], name: "index_enrollments_on_student_id"
  end

  create_table "students", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "cpf", null: false
    t.string "name", null: false
    t.string "email", null: false
    t.string "cep", null: false
    t.string "state", null: false
    t.string "city", null: false
    t.string "number", null: false
    t.string "address", null: false
    t.date "date_of_birth", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cpf"], name: "index_students_on_cpf", unique: true
    t.index ["email"], name: "index_students_on_email", unique: true
  end

  create_table "weapons", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "serie_number", null: false
    t.string "model"
    t.bigint "caliber_id", null: false
    t.bigint "brand_id", null: false
    t.boolean "active", default: true, null: false
    t.string "system_register", default: "sigma", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "number_craf", null: false
    t.string "bore", null: false
    t.string "bore_direction"
    t.string "weapon_type", null: false
    t.index ["brand_id"], name: "index_weapons_on_brand_id"
    t.index ["caliber_id"], name: "index_weapons_on_caliber_id"
    t.index ["serie_number"], name: "index_weapons_on_serie_number", unique: true
    t.check_constraint "`bore` in (_utf8mb4'RAIADA',_utf8mb4'LISA')", name: "bore_check_values"
  end

  add_foreign_key "class_groups", "courses"
  add_foreign_key "enrollments", "class_groups"
  add_foreign_key "enrollments", "students"
  add_foreign_key "weapons", "brands"
  add_foreign_key "weapons", "calibers"
end
