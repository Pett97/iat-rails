require "test_helper"

class StudentTest < ActiveSupport::TestCase
  test "deve ser possivel criar novo aluno" do
    base = students(:one)
    student = Student.new(
      cpf: "99988877766",
      name: base.name,
      email: "novo_aluno@example.com",
      cep: base.cep,
      state: base.state,
      city: base.city,
      number: base.number,
      address: base.address,
      date_of_birth: base.date_of_birth
    )

    assert student.save
  end

  test "nao deve ser possivel criar novo aluno com um cpf ja informado" do
    base = students(:one)
    student = Student.new(
      cpf: base.cpf,
      name: base.name,
      email: "outro_aluno@example.com",
      cep: base.cep,
      state: base.state,
      city: base.city,
      number: base.number,
      address: base.address,
      date_of_birth: base.date_of_birth
    )

    assert_not student.save
  end

  test "nao deve ser possivel criar um novo aluno com um email ja cadastrado" do
    base = students(:one)
    student = Student.new(
      cpf: "02075040900",
      name: base.name,
      email: base.email,
      cep: base.cep,
      state: base.state,
      city: base.city,
      number: base.number,
      address: base.address,
      date_of_birth: base.date_of_birth
    )

    assert_not student.save
  end
end
