module Enrollments
  class EnrollmentService
    def self.create(class_group, params)
      enrollment = class_group.enrollments.new(params)
      enrollment.save if enrollment.valid?
      enrollment
    end

    def self.update(enrollment, params)
      enrollment.update(params)
      enrollment
    end

    def self.delete(enrollment)
      enrollment.destroy
      enrollment
    end
  end
end
