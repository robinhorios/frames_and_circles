require 'rails_helper'

RSpec.describe FullyContainedInFrameValidator, type: :validator do
  let(:frame) { create(:frame, center_x: 10, center_y: 10, width: 10, height: 10) }

  let(:validatable) do
    Class.new do
      include ActiveModel::Validations

      attr_accessor :frame, :center_x, :center_y, :diameter

      validates_with FullyContainedInFrameValidator
    end.new
  end

  it 'is valid when the circle is fully contained within the frame' do
    validatable.frame = frame
    validatable.center_x = 10
    validatable.center_y = 10
    validatable.diameter = 4

    expect(validatable).to be_valid
  end

  it 'its valida when the circle is exactly the size of the frame' do
    validatable.frame = frame
    validatable.center_x = 10
    validatable.center_y = 10
    validatable.diameter = 10

    expect(validatable).to be_valid
  end

  it 'is invalid when the circle is partially outside' do
    validatable.frame = frame
    validatable.center_x = 13
    validatable.center_y = 13
    validatable.diameter = 6

    expect(validatable).not_to be_valid
    expect(validatable.errors.full_messages).to include("must be fully contained within the frame")
  end
end
