module ApplicationHelper
  def format_date(date, fallback: "_")
    return fallback if date.blank?

    date = Date.parse(date) if date.is_a?(String)

    date.strftime("%d/%m/%Y")
  rescue ArgumentError, TypeError
    fallback
  end
end
