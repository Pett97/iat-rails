class CreateCourseClass < ActiveRecord::Migration[8.1]
  def change
    create_table :course_classes do |t|
      t.integer :name, null: false
      t.integer :capacity, null: false
      t.integer :period, null: false
      t.belongs_to :course, null: false, foreign_key: true
      t.timestamps
    end
  end
end
