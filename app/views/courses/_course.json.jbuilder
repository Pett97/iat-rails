json.extract! course, :id, :name, :title, :sub_title, :start_date, :end_date, :student_capacity, :status, :created_at, :updated_at
json.url course_url(course, format: :json)
