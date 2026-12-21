class ClassGroupsController < ApplicationController
  before_action :set_course, only: %i[ new create ]
  before_action :set_class_group, only: %i[ show edit update destroy chart ]
  before_action :ensure_course_open, only: %i[ new create edit update destroy ]

  def show
    load_show_data
  end

  def chart
    load_show_data
    render partial: "chart_modal", locals: { class_group: @class_group }
  end

  def new
    @class_group = @course.class_groups.build(capacity: @course.student_capacity)
  end

  def edit
  end

  def create
    @class_group = ClassGroups::ClassGroupService.create(@course, class_group_params)

    respond_to do |format|
      if @class_group.persisted?
        format.html { redirect_to @class_group, notice: "Turma foi criada com sucesso." }
        format.json { render :show, status: :created, location: @class_group }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @class_group.errors, status: :unprocessable_content }
      end
    end
  end

  def update
    @class_group = ClassGroups::ClassGroupService.update(@class_group, class_group_params)

    respond_to do |format|
      if @class_group.errors.empty?
        format.html { redirect_to @class_group, notice: "Turma foi atualizada com sucesso.", status: :see_other }
        format.json { render :show, status: :ok, location: @class_group }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @class_group.errors, status: :unprocessable_content }
      end
    end
  end

  def destroy
    course = @class_group.course
    ClassGroups::ClassGroupService.delete(@class_group)

    respond_to do |format|
      if @class_group.destroyed?
        format.html { redirect_to course, notice: "Turma foi deletada com sucesso.", status: :see_other }
        format.json { head :no_content }
      else
        format.html { redirect_to @class_group, alert: @class_group.errors.full_messages.to_sentence, status: :see_other }
        format.json { render json: @class_group.errors, status: :unprocessable_content }
      end
    end
  end

  private
    def set_course
      @course = Course.find(params.expect(:course_id))
    end

    def set_class_group
      @class_group = ClassGroup.includes(:course, enrollments: :student).find(params.expect(:id))
      @course = @class_group.course
    end

    def load_show_data
      @enrollments = @class_group.enrollments.includes(:student)
      @enrollment = Enrollment.new
      @available_students = Student.where.not(id: @class_group.student_ids).order(:name)
    end

    def ensure_course_open
      course = @course || @class_group.course
      return unless course.finished?

      redirect_to course, alert: "Curso finalizado. Não é possível alterar turmas, matrículas ou notas."
    end

    def class_group_params
      params.expect(class_group: [ :name, :capacity, :period ])
    end
end
