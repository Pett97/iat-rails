json.extract! @class_group, :id, :name, :capacity, :period, :course_id, :created_at, :updated_at
json.url class_group_url(@class_group, format: :json)
