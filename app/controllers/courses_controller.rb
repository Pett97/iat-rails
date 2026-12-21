class CoursesController < ApplicationController
  before_action :set_course, only: %i[ show edit update destroy ]
  before_action :load_form_options, only:  %i[ show edit update new create]

  # GET /courses or /courses.json
  def index
    @courses = Courses::CourseService.list
  end

  # GET /courses/1 or /courses/1.json
  def show
    @class_groups = ClassGroups::ClassGroupService.list(@course)
  end

  # GET /courses/new
  def new
    @course = Course.new(max_grade: 10)
  end

  # GET /courses/1/edit
  def edit
  end

  # POST /courses or /courses.json
  def create
    @course = Courses::CourseService.create(course_params)

    respond_to do |format|
      if @course.persisted?
        format.html { redirect_to @course, notice: "Curso foi criado com sucesso." }
        format.json { render :show, status: :created, location: @course }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @course.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /courses/1 or /courses/1.json
  def update
    @course_for_update = Courses::CourseService.update(@course, course_params)

    respond_to do |format|
      if @course_for_update.errors.empty?
        format.html { redirect_to @course_for_update, notice: "Curso foi atualizado com sucesso.", status: :see_other }
        format.json { render :show, status: :ok, location: @course_for_update }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @course_for_update.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /courses/1 or /courses/1.json
  def destroy
    Courses::CourseService.delete(@course)
    respond_to do |format|
      format.html { redirect_to courses_path, notice: "Curso foi Deletado com .", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_course
      @course = Course.find(params.expect(:id))
    end

    def load_form_options
      @status_courses = CourseStatus::EXTENDED_COURSES_STATUS
    end

    # Only allow a list of trusted parameters through.
    def course_params
      params.expect(course: [ :name, :title, :sub_title, :start_date, :end_date, :student_capacity, :max_grade, :status ])
    end
end
