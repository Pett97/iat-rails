require "test_helper"

class EnrollmentTest < ActiveSupport::TestCase
  test "deve matricular aluno quando houver vaga" do
    enrollment = Enrollment.new(student: students(:two), class_group: class_groups(:one))

    assert enrollment.save
  end

  test "nao deve matricular aluno quando a turma estiver lotada" do
    enrollment = Enrollment.new(student: students(:one), class_group: class_groups(:full))

    assert_not enrollment.save
    assert_includes enrollment.errors[:base], "A turma atingiu a capacidade máxima"
  end

  test "nao deve aceitar nota negativa" do
    enrollment = enrollments(:one)
    enrollment.grade = -1

    assert_not enrollment.save
    assert_includes enrollment.errors[:grade], "não pode ser negativa"
  end

  test "nao deve aceitar nota acima da nota maxima do curso" do
    enrollment = enrollments(:one)
    enrollment.grade = courses(:one).max_grade + 1

    assert_not enrollment.save
    assert_includes enrollment.errors[:grade], "não pode ultrapassar a nota máxima do curso (#{courses(:one).max_grade})"
  end

  test "nao deve alterar matricula de curso finalizado" do
    enrollment = enrollments(:finished)
    enrollment.grade = 9

    assert_not enrollment.save
    assert_includes enrollment.errors[:base], "Não é possível alterar matrículas ou notas de um curso finalizado"
  end

  test "nao deve remover matricula de curso finalizado" do
    enrollment = enrollments(:finished)

    assert_no_difference("Enrollment.count") do
      assert_not enrollment.destroy
    end
  end

  test "certificado fica disponivel apenas com curso finalizado" do
    assert_not enrollments(:one).certificate_available?
    assert enrollments(:finished).certificate_available?
  end
end
