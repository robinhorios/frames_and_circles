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
  end
end
