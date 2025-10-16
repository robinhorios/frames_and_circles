require 'rails_helper'

RSpec.describe Frame, type: :model do
  describe 'associations' do
    it 'destroys associated circles when destroyed' do
      frame = create(:frame)
      create(:circle, frame: frame)

      expect { frame.destroy }.to change { Circle.count }.by(-1)
    end
  end

  describe 'standard validations' do
    it 'its valid with valid attributes' do
      expect(build(:frame)).to be_valid
    end

    it 'its invalid without a width' do
      frame = build(:frame, width: nil)

      expect(frame).not_to be_valid
      expect(frame.errors[:width]).to include("can't be blank")
    end

    it 'its invalid without a height' do
      frame = build(:frame, height: nil)

      expect(frame).not_to be_valid
      expect(frame.errors[:height]).to include("can't be blank")
    end

    it 'its invalid without a center_x' do
      frame = build(:frame, center_x: nil)

      expect(frame).not_to be_valid
      expect(frame.errors[:center_x]).to include("can't be blank")
    end

    it 'its invalid without a center_y' do
      frame = build(:frame, center_y: nil)

      expect(frame).not_to be_valid
      expect(frame.errors[:center_y]).to include("can't be blank")
    end

    it 'is invalid with a non-positive height' do
      frame = build(:frame, height: 0)

      expect(frame).not_to be_valid
      expect(frame.errors[:height]).to include("must be greater than 0")
    end
  end

  describe 'custom validations' do
    context 'when checking for overlap' do
      let!(:existing_frame)  { create(:frame, center_x: 10, center_y: 10, width: 10, height: 10) }

      it 'is invalid if it overlaps another frame' do
        overlapping_frame = build(:frame, center_x: 14, center_y: 14, width: 10, height: 10)

         expect(overlapping_frame).not_to be_valid
         expect(overlapping_frame.errors.full_messages).to include("overlaps with or touches another frame")
      end
    end
  end
end
