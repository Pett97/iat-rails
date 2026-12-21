class Enrollment < ApplicationRecord
  belongs_to :student
  belongs_to :class_group

  delegate :course, to: :class_group, allow_nil: true

  validates :student_id, uniqueness: { scope: :class_group_id, message: "já está matriculado nesta turma" }
  validate :class_group_has_capacity, on: :create
  validate :grade_within_course_limit
  validate :course_must_be_open

  before_destroy :ensure_course_open_for_destroy

  def certificate_available?
    course&.finished?
  end

  private
    def class_group_has_capacity
      return if class_group.blank?
      return if class_group.enrollments.count < class_group.capacity

      errors.add(:base, "A turma atingiu a capacidade máxima")
    end

    def grade_within_course_limit
      return if grade.nil?

      if grade.negative?
        errors.add(:grade, "não pode ser negativa")
      elsif course && grade > course.max_grade
        errors.add(:grade, "não pode ultrapassar a nota máxima do curso (#{course.max_grade})")
      end
    end

    def course_must_be_open
      return unless course&.finished?

      errors.add(:base, "Não é possível alterar matrículas ou notas de um curso finalizado")
    end

    def ensure_course_open_for_destroy
      return unless course&.finished?

      errors.add(:base, "Não é possível alterar matrículas ou notas de um curso finalizado")
      throw :abort
    end
end
