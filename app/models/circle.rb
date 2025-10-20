class Circle < ApplicationRecord
  belongs_to :frame

  validates :center_x, :center_y, :diameter, presence: true
  validates :diameter, numericality: { greater_than: 0 }
  validates_with FullyContainedInFrameValidator
  validates_with OverlappingCirclesValidator

  scope :specified_radius, ->(x, y, r) {
    search_x = x.to_f
    search_y = y.to_f
    search_radius = r.to_f
    distance_squared_sql = "((#{search_x} - center_x) * (#{search_x} - center_x) + (#{search_y} - center_y) * (#{search_y} - center_y))"

    where("sqrt(#{distance_squared_sql}) + (diameter / 2.0) <= ?", search_radius)
  }
end
