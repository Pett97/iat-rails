require "test_helper"

class ClassGroupsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @course = courses(:one)
    @class_group = class_groups(:one)
  end

  test "should show class group with occupancy chart" do
    get class_group_url(@class_group)

    assert_response :success
    assert_select "svg.occupancy-pie"
    assert_select "dialog"
  end

  test "should get new" do
    get new_course_class_group_url(@course)

    assert_response :success
  end

  test "should create class group" do
    assert_difference("ClassGroup.count") do
      post course_class_groups_url(@course), params: { class_group: { name: "Turma Noite", capacity: 20, period: "noite" } }
    end

    assert_redirected_to class_group_url(ClassGroup.last)
  end

  test "should not create class group above course capacity" do
    assert_no_difference("ClassGroup.count") do
      post course_class_groups_url(@course), params: { class_group: { name: "Turma Grande", capacity: @course.student_capacity + 1, period: "manha" } }
    end

    assert_response :unprocessable_content
  end

  test "should update class group" do
    patch class_group_url(@class_group), params: { class_group: { name: "Turma B", capacity: @class_group.capacity, period: "tarde" } }

    assert_redirected_to class_group_url(@class_group)
    assert_equal "Turma B", @class_group.reload.name
  end

  test "should block management when course is finished" do
    finished_course = courses(:finished)

    get new_course_class_group_url(finished_course)
    assert_redirected_to course_url(finished_course)

    assert_no_difference("ClassGroup.count") do
      post course_class_groups_url(finished_course), params: { class_group: { name: "Turma Bloqueada", capacity: 10, period: "manha" } }
    end
    assert_redirected_to course_url(finished_course)
  end
end
