class AddMaxGradeToCourses < ActiveRecord::Migration[8.1]
  def change
    add_column :courses, :max_grade, :decimal, precision: 5, scale: 2, null: false, default: 10
  end
end
