require "test_helper"

class EnrollmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @class_group = class_groups(:one)
    @enrollment = enrollments(:one)
  end

  test "should enroll student when class group has vacancy" do
    assert_difference("Enrollment.count") do
      post class_group_enrollments_url(@class_group), params: { enrollment: { student_id: students(:two).id } }
    end

    assert_redirected_to class_group_url(@class_group)
  end

  test "should not enroll student when class group is full" do
    full_group = class_groups(:full)

    assert_no_difference("Enrollment.count") do
      post class_group_enrollments_url(full_group), params: { enrollment: { student_id: students(:one).id } }
    end

    assert_redirected_to class_group_url(full_group)
    follow_redirect!
    assert_match "capacidade máxima", response.body
  end

  test "should update grade within max grade" do
    patch enrollment_url(@enrollment), params: { enrollment: { grade: 9.5 } }

    assert_redirected_to class_group_url(@class_group)
    assert_equal 9.5, @enrollment.reload.grade
  end

  test "should not update grade above course max grade" do
    patch enrollment_url(@enrollment), params: { enrollment: { grade: courses(:one).max_grade + 1 } }

    assert_redirected_to class_group_url(@class_group)
    assert_equal 8.5, @enrollment.reload.grade
  end

  test "should block enrollment changes when course is finished" do
    enrollment = enrollments(:finished)
    class_group = enrollment.class_group

    assert_no_difference("Enrollment.count") do
      post class_group_enrollments_url(class_group), params: { enrollment: { student_id: students(:one).id } }
    end
    assert_redirected_to class_group_url(class_group)

    patch enrollment_url(enrollment), params: { enrollment: { grade: 10 } }
    assert_redirected_to class_group_url(class_group)
    assert_equal 7.0, enrollment.reload.grade

    assert_no_difference("Enrollment.count") do
      delete enrollment_url(enrollment)
    end
    assert_redirected_to class_group_url(class_group)
  end

  test "should refuse certificate before course is finished" do
    get certificate_enrollment_url(@enrollment)

    assert_redirected_to class_group_url(@class_group)
  end

  test "should issue certificate after course is finished" do
    enrollment = enrollments(:finished)

    get certificate_enrollment_url(enrollment)

    assert_response :success
    assert_select "h1", enrollment.course.title
    assert_match enrollment.student.name, response.body
  end
end
