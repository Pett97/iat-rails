class CreateCourses < ActiveRecord::Migration[8.1]
  def change
    create_table :courses do |t|
      t.string :name, null: false
      t.string :title, null: false
      t.string :sub_title, null: false
      t.date :start_date, null: false
      t.date :end_date, null: false
      t.integer :student_capacity, null: false
      t.integer :status, null: false

      t.timestamps
    end
  end
end
