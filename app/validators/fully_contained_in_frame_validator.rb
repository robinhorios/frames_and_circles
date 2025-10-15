# frozen_string_literal: true

class FullyContainedInFrameValidator < ActiveModel::Validator
  def validate(record)
    frame = record.frame

    return unless frame.present? && record.center_x.present? && record.center_y.present? && record.diameter.present?

    radius = record.diameter / 2.0

    frame_left   = frame.center_x - (frame.width / 2.0) 
    frame_right  = frame.center_x + (frame.width / 2.0)
    frame_bottom = frame.center_y - (frame.height / 2.0)
    frame_top    = frame.center_y + (frame.height / 2.0)

    circle_left   = record.center_x - radius
    circle_right  = record.center_x + radius
    circle_bottom = record.center_y - radius
    circle_top    = record.center_y + radius

    is_contained = circle_left >= frame_left &&
                   circle_right <= frame_right &&
                   circle_bottom >= frame_bottom &&
                   circle_top <= frame_top

    unless is_contained
      record.errors.add(:base, (options[:message] || "must be fully contained within the frame"))
    end
  end
end
