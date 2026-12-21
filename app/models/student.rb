class Student < ApplicationRecord
  has_many :enrollments, dependent: :destroy
  has_many :class_groups, through: :enrollments
  has_many :courses, through: :class_groups

  normalizes :email, with: ->(e) { e.strip.downcase }
  normalizes :cpf, with: ->(c) { c.gsub(/\D/, "") }

  validates :cpf,
            presence: true,
            uniqueness: { message: "esse cpf já está cadastrado" }

  validates :email,
            presence: true,
            uniqueness: { case_sensitive: false, message: "Esse email já está cadastrado a um aluno" }
end
