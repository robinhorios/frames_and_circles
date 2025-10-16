# frozen_string_literal: true

class OverlappingCirclesValidator < ActiveModel::Validator
  def validate(record)
    return unless record.frame.present? && record.center_x.present? && record.center_y.present? && record.diameter.present?

    radius1 = record.diameter / 2.0
    x1 = record.center_x
    y1 = record.center_y

    distance_squared_sql = "((#{x1} - center_x) * (#{x1} - center_x) + (#{y1} - center_y) * (#{y1} - center_y))"
    sum_of_radii_squared_sql = "((#{radius1} + (diameter / 2.0)) * (#{radius1} + (diameter / 2.0)))"

    is_overlapping = record.frame.circles.where.not(id: record.id)
                                        .where("#{distance_squared_sql} <= #{sum_of_radii_squared_sql}")
                                        .exists?

    if is_overlapping
      record.errors.add(:base, "overlaps with or touches another circle in the same frame")
    end
  end
end
