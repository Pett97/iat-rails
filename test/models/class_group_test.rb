require "test_helper"

class ClassGroupTest < ActiveSupport::TestCase
  test "deve criar turma dentro da capacidade do curso" do
    class_group = ClassGroup.new(valid_class_group_attributes)

    assert class_group.save
  end

  test "nao deve criar turma com capacidade acima do limite do curso" do
    class_group = ClassGroup.new(valid_class_group_attributes(capacity: courses(:one).student_capacity + 1))

    assert_not class_group.save
    assert_includes class_group.errors[:capacity], "não pode ultrapassar a capacidade do curso (#{courses(:one).student_capacity})"
  end

  test "nao deve alterar turma de curso finalizado" do
    class_group = class_groups(:finished_group)
    class_group.name = "Turma Alterada"

    assert_not class_group.save
    assert_includes class_group.errors[:base], "Não é possível alterar turmas de um curso finalizado"
  end

  test "nao deve remover turma de curso finalizado" do
    class_group = class_groups(:finished_group)

    assert_no_difference("ClassGroup.count") do
      assert_not class_group.destroy
    end
  end

  private
    def valid_class_group_attributes(overrides = {})
      {
        name: "Turma Nova",
        capacity: 10,
        period: :manha,
        course: courses(:one)
      }.merge(overrides)
    end
end
