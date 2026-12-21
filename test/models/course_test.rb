require "test_helper"

class CourseTest < ActiveSupport::TestCase
  test "devo conseguir salvar um curso" do
    course = Course.new(valid_course_attributes)
    assert course.save
  end

  private

  def valid_course_attributes(overrides = {})
    base = courses(:one)

    {
      name: base.name,
      title: base.title,
      sub_title: base.sub_title,
      start_date: Date. current,
      end_date: Date.current+1,
      student_capacity: base.student_capacity,
      max_grade: base.max_grade,
      status: base.status
    }.merge(overrides)
  end
end
