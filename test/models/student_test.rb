require "test_helper"

class StudentTest < ActiveSupport::TestCase
  test "deve ser possivel criar novo aluno" do
    student = Student.new(valid_student_attributes)
    assert student.save
  end

  test "nao deve ser possivel criar novo aluno com um cpf ja informado" do
    base = students(:one)
    student = Student.new(valid_student_attributes(cpf: base.cpf, email: "outro_aluno@example.com"))

    assert_not student.save
  end

  test "nao deve ser possivel criar um novo aluno com um email ja cadastrado" do
    base = students(:two)
    student = Student.new(valid_student_attributes(cpf: "02075040900", email: base.email))

    assert_not student.save
  end

  test "deve ser possivel atualizar um aluno" do
    student = Student.create!(valid_student_attributes(cpf: "99983377777", email: "novo_aluno3@example.com"))

    assert student.update(
      cpf: "65015940900",
      email: "novo_aluno4@example.com",
      city: "Guarapuava"
    )
    assert_equal "65015940900", student.reload.cpf
    assert_equal "novo_aluno4@example.com", student.email
  end

  private

  def valid_student_attributes(overrides = {})
    base = students(:one)

    {
      cpf: "99988877766",
      name: base.name,
      email: "novo_aluno@example.com",
      cep: base.cep,
      state: base.state,
      city: base.city,
      number: base.number,
      address: base.address,
      date_of_birth: base.date_of_birth
    }.merge(overrides)
  end
end
