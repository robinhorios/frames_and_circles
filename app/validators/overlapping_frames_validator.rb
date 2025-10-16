# frozen_string_literal: true

class OverlappingFramesValidator < ActiveModel::Validator
  def validate(record)
    return unless record.center_x.present? && record.center_y.present? && record.width.present? && record.height.present?

    record_left = record.center_x - (record.width / 2.0)
    record_right = record.center_x + (record.width / 2.0)
    record_bottom = record.center_y - (record.height / 2.0)
    record_top = record.center_y + (record.height / 2.0)

    overlapping_frames = Frame.where.not(id: record.id)
                              .where("? >= (center_x - (width / 2.0))", record_right)
                              .where("? <= (center_x + (width / 2.0))", record_left)
                              .where("? >= (center_y - (height / 2.0))", record_top)
                              .where("? <= (center_y + (height / 2.0))", record_bottom)

    if overlapping_frames.exists?
      record.errors.add(:base, "overlaps with or touches another frame")
    end
  end
end
