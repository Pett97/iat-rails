module Courses
  class CourseService
    def self.list
      Course.all
    end

    def self.create(params)
      course = Course.new(params)
      if course.valid?
        course.save
      end
      course
    end

    def self.update(course, params)
      course.update(params)
      course
    end

    def self.delete(course)
      course.destroy!
    end

    def self.find(params)
      Course.find(params.expect(:id))
    end
  end
end
