class Frame < ApplicationRecord
  has_many :circles, dependent: :destroy

  accepts_nested_attributes_for :circles

  validates :center_x, :center_y, :width, :height, presence: true
  validates :width, :height, numericality: { greater_than: 0 }
  validates_with OverlappingFramesValidator

  def circle_metrics
    return {} if circles.empty?

    {
      total_circles: circles.count,
      topmost_circle_y: circles.maximum(:center_y),
      bottommost_circle_y: circles.minimum(:center_y),
      leftmost_circle_x: circles.minimum(:center_x),
      rightmost_circle_x: circles.maximum(:center_x)
    }
  end
end
