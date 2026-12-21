class Course < ApplicationRecord
  enum :status,
   CourseStatus::EXTENDED_COURSES_STATUS

  has_many :class_groups, dependent: :destroy
  has_many :enrollments, through: :class_groups
  has_many :students, through: :enrollments

  before_validation :start_date_check
  before_validation :end_date_check

  validates :name, :title, :sub_title, presence: true, length: { minimum: 4, message: "o nome/titulo/sub-titulo:  tem que ter no minimo 4 caracteres" }

  validates :start_date, :end_date, presence: true
  validates :student_capacity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :max_grade, presence: true, numericality: { greater_than: 0 }

  def finished?
    finalizado?
  end

  private
  def start_date_check
    return if start_date.blank?

    if start_date < Date.current
    errors.add(:start_date, "deve ser maior ou igual à data atual")
    end
  end

  def end_date_check
    return if end_date.blank?

    if end_date < Date.current
        errors.add(:end_date, "deve ser maior ou igual à data atual")
    end
  end
end
