class Student < ApplicationRecord
  before_validation :validate_cpf_uniqueness
  private
  def validate_cpf_uniqueness
    return if cpf.blank?

    existing_record = Student.where(cpf: cpf).where.not(id: id).exists?

    if existing_record
    errors.add(:cpf, "esse cpf ja está cadastrado ")
    end
  end

  def validate_email_uniqueness
    return if email.blank?
      exsisting_record = Student.where(email: email).where.not(id: id).exists?

      if exsisting_record
            errors.add(:email, "Esse email ja está cadastrando a um aluno ")
      end
  end
end
