FactoryBot.define do
  factory :circle do
    association :frame

    center_x { 10.0 }
    center_y { 10.0 }
    diameter { 5.0 }
  end
end
