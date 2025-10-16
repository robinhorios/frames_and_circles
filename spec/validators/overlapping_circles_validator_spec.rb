require 'rails_helper'

RSpec.describe OverlappingCirclesValidator, type: :validator do
  let(:frame) { create(:frame, center_x: 10, center_y: 10, width: 10, height: 10) }
  let!(:existing_circle) { create(:circle, frame: frame, center_x: 9, center_y: 9, diameter: 6) }

  context 'when a new circle does not overlap' do
    it 'is valid' do
      far_away_circle = build(:circle, frame: frame, center_x: 13, center_y: 8, diameter: 2)

      expect(far_away_circle).to be_valid
    end
  end

  context 'when a new circle overlaps an existing circle' do
    it 'is invalid' do
      overlaping_circle = build(:circle, frame: frame, center_x: 12.5, center_y: 8, diameter: 2)

      expect(overlaping_circle).not_to be_valid
      expect(overlaping_circle.errors.full_messages).to include('overlaps with or touches another circle in the same frame')
    end
  end
end
