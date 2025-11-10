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

ActiveRecord::Schema[8.0].define(version: 2025_11_10_173030) do
  create_table "feedbacks", force: :cascade do |t|
    t.integer "service_request_id", null: false
    t.integer "rating"
    t.text "comment"
    t.string "user_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["service_request_id"], name: "index_feedbacks_on_service_request_id"
  end

  create_table "ingredients", force: :cascade do |t|
    t.string "name"
    t.integer "calories"
    t.decimal "protein"
    t.decimal "carbs"
    t.decimal "fats"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "recipe_ingredients", force: :cascade do |t|
    t.integer "recipe_id", null: false
    t.integer "ingredient_id", null: false
    t.string "quantity"
    t.string "unit"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ingredient_id"], name: "index_recipe_ingredients_on_ingredient_id"
    t.index ["recipe_id"], name: "index_recipe_ingredients_on_recipe_id"
  end

  create_table "recipes", force: :cascade do |t|
    t.string "name"
    t.integer "cook_time"
    t.integer "servings"
    t.text "instructions"
    t.string "cuisine_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "reviews", force: :cascade do |t|
    t.integer "recipe_id", null: false
    t.integer "rating"
    t.text "comment"
    t.string "user_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id"], name: "index_reviews_on_recipe_id"
  end

  create_table "service_requests", force: :cascade do |t|
    t.string "request_type"
    t.string "status"
    t.string "address"
    t.string "ward"
    t.date "date_created"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "transit_routes", force: :cascade do |t|
    t.string "route_number"
    t.string "name"
    t.string "route_type"
    t.string "coverage_area"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "transit_stops", force: :cascade do |t|
    t.integer "transit_route_id", null: false
    t.string "stop_number"
    t.string "name"
    t.decimal "latitude"
    t.decimal "longitude"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["transit_route_id"], name: "index_transit_stops_on_transit_route_id"
  end

  add_foreign_key "feedbacks", "service_requests"
  add_foreign_key "recipe_ingredients", "ingredients"
  add_foreign_key "recipe_ingredients", "recipes"
  add_foreign_key "reviews", "recipes"
  add_foreign_key "transit_stops", "transit_routes"
end
