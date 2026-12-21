class CreateEnrollments < ActiveRecord::Migration[8.1]
  def change
    create_table :enrollments do |t|
      t.belongs_to :student, null: false, foreign_key: true
      t.belongs_to :class_group, null: false, foreign_key: true
      t.decimal :grade, precision: 5, scale: 2
      t.timestamps
    end

    add_index :enrollments, [ :student_id, :class_group_id ], unique: true
  end
end
