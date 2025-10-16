require 'rails_helper'

RSpec.describe OverlappingFramesValidator, type: :validator do
  let!(:existing_frame) { create(:frame, center_x: 10, center_y: 10, width: 10, height: 10) }

  context 'when frames do not overlap' do
    it 'is valid' do
      valid_frame = build(:frame, center_x: 30, center_y: 30, width: 10, height: 10)

      expect(valid_frame).to be_valid
    end
  end

  context 'when frames partially overlap' do
    it 'is invalid' do
      invalid_frame = build(:frame, center_x: 19, center_y: 10, width: 10, height: 10)

      expect(invalid_frame).not_to be_valid
      expect(invalid_frame.errors.full_messages).to include("overlaps with or touches another frame")
    end
  end

  context 'when frames touch at the edge' do
    it 'is invalid' do
      invalid_frame = build(:frame, center_x: 20, center_y: 10, width: 10, height: 10)

      expect(invalid_frame).not_to be_valid
      expect(invalid_frame.errors.full_messages).to include("overlaps with or touches another frame")
    end
  end
end
