module ClassGroups
  class ClassGroupService
    def self.list(course)
      course.class_groups.includes(:enrollments).order(:name)
    end

    def self.create(course, params)
      class_group = course.class_groups.new(params)
      class_group.save if class_group.valid?
      class_group
    end

    def self.update(class_group, params)
      class_group.update(params)
      class_group
    end

    def self.delete(class_group)
      class_group.destroy
      class_group
    end
  end
end
