require 'rails_helper'

RSpec.describe Circle, type: :model do
  let(:frame) { create(:frame, center_x: 10, center_y: 10, width: 20, height: 20) }

  describe 'associations' do
    it 'belongs to a frame' do
      circle = build(:circle)

      expect(circle.frame).to be_a(Frame)
    end
  end

  describe 'standard validations' do
    it 'is valid with valid attributes' do
      expect(build(:circle, frame: frame)).to be_valid
    end

    it 'is invalid without a center_x' do
      circle = build(:circle, frame: frame, center_x: nil)

      expect(circle).not_to be_valid
      expect(circle.errors[:center_x]).to include("can't be blank")
    end

    it 'is invalid with a non-positive diameter' do
      circle = build(:circle, frame: frame, diameter: 0)

      expect(circle).not_to be_valid
      expect(circle.errors[:diameter]).to include('must be greater than 0')
    end
  end

  describe 'custom validations integration' do
    context 'when checking for containment' do
      it 'is invalid if the circle is outside the frame' do
        circle = build(:circle, frame: frame, center_x: 20, diameter: 2)

        expect(circle).not_to be_valid
        expect(circle.errors.full_messages).to include('must be fully contained within the frame')
      end
    end

    context 'when checking for overlap' do
      let!(:existing_circle) { create(:circle, frame: frame, center_x: 5, center_y: 5, diameter: 4) }

      it 'is invalid if it overlaps with another circle' do
        overlapping_circle = build(:circle, frame: frame, center_x: 9, center_y: 5, diameter: 4)

        expect(overlapping_circle).not_to be_valid
        expect(overlapping_circle.errors.full_messages).to include('overlaps with or touches another circle in the same frame')
      end

      it 'is valid if it does not overlap' do
        far_away_circle = build(:circle, frame: frame, center_x: 15, center_y: 15, diameter: 2)

        expect(far_away_circle).to be_valid
      end
    end
  end
end
