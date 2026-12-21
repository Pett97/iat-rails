class EnrollmentsController < ApplicationController
  before_action :set_class_group, only: %i[ create ]
  before_action :set_enrollment, only: %i[ update destroy certificate ]
  before_action :ensure_course_open, only: %i[ create update destroy ]
  before_action :ensure_certificate_available, only: %i[ certificate ]

  def create
    @enrollment = Enrollments::EnrollmentService.create(@class_group, enrollment_params)

    if @enrollment.persisted?
      redirect_to @class_group, notice: "Aluno matriculado com sucesso."
    else
      redirect_to @class_group, alert: @enrollment.errors.full_messages.to_sentence
    end
  end

  def update
    @enrollment = Enrollments::EnrollmentService.update(@enrollment, enrollment_grade_params)

    if @enrollment.errors.empty?
      redirect_to @enrollment.class_group, notice: "Nota atualizada com sucesso.", status: :see_other
    else
      redirect_to @enrollment.class_group, alert: @enrollment.errors.full_messages.to_sentence, status: :see_other
    end
  end

  def destroy
    class_group = @enrollment.class_group
    Enrollments::EnrollmentService.delete(@enrollment)

    if @enrollment.destroyed?
      redirect_to class_group, notice: "Matrícula removida com sucesso.", status: :see_other
    else
      redirect_to class_group, alert: @enrollment.errors.full_messages.to_sentence, status: :see_other
    end
  end

  def certificate
  end

  private
    def set_class_group
      @class_group = ClassGroup.find(params.expect(:class_group_id))
    end

    def set_enrollment
      @enrollment = Enrollment.includes(:student, class_group: :course).find(params.expect(:id))
    end

    def ensure_course_open
      course = (@class_group || @enrollment.class_group).course
      return unless course.finished?

      redirect_to (@class_group || @enrollment.class_group), alert: "Curso finalizado. Não é possível alterar turmas, matrículas ou notas."
    end

    def ensure_certificate_available
      return if @enrollment.certificate_available?

      redirect_to @enrollment.class_group, alert: "O certificado só pode ser emitido após a finalização do curso."
    end

    def enrollment_params
      params.expect(enrollment: [ :student_id, :grade ])
    end

    def enrollment_grade_params
      params.expect(enrollment: [ :grade ])
    end
end
