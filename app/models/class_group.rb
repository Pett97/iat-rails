class ClassGroup < ApplicationRecord
  belongs_to :course
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments

  enum :period, ClassGroupPeriod::PERIODS

  validates :name, presence: true
  validates :capacity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :period, presence: true
  validate :capacity_within_course_limit
  validate :capacity_not_below_occupancy
  validate :course_must_be_open

  before_destroy :ensure_course_open_for_destroy

  def occupied_count
    enrollments.count
  end

  def available_seats
    [ capacity.to_i - occupied_count, 0 ].max
  end

  def period_label
    ClassGroupPeriod::LABELS[period]
  end

  private
    def capacity_within_course_limit
      return if capacity.blank? || course.blank? || course.student_capacity.blank?
      return if capacity <= course.student_capacity

      errors.add(:capacity, "não pode ultrapassar a capacidade do curso (#{course.student_capacity})")
    end

    def capacity_not_below_occupancy
      return if capacity.blank? || new_record?
      return if capacity >= enrollments.count

      errors.add(:capacity, "não pode ser menor que o número de alunos matriculados")
    end

    def course_must_be_open
      return unless course&.finished?

      errors.add(:base, "Não é possível alterar turmas de um curso finalizado")
    end

    def ensure_course_open_for_destroy
      return unless course&.finished?

      errors.add(:base, "Não é possível alterar turmas de um curso finalizado")
      throw :abort
    end
end
