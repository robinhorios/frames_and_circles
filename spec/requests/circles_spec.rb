require 'rails_helper'

RSpec.describe "Circles API", type: :request do
  let!(:frame) { create(:frame, center_x: 10, center_y: 10, width: 20, height: 20) }
  let!(:circle) { create(:circle, frame: frame, center_x: 10, center_y: 10, diameter: 5) }

  describe "GET /circles" do
    it "returns all circles" do
      get "/circles"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(1)
    end

    context "with search parameters" do
      let!(:second_frame) { create(:frame, center_x: 10, center_y: 40, width: 20, height: 20) }
      let!(:circle_in_second_frame) { create(:circle, frame: second_frame, center_x: 10, center_y: 40, diameter: 5) }
      let(:second_circle) { create(:circle, frame: frame, center_x: 7.5, center_y: 9, diameter: 1) }
      let(:third_circle) { create(:circle, frame: frame, center_x: 9, center_y: 9, diameter: 1) }
      let(:fourth_circle) { create(:circle, frame: frame, center_x: 14, center_y: 7.5, diameter: 2) }

      before do
        circle.destroy
      end

      it "returns only circles within the search area" do
        second_circle
        third_circle
        fourth_circle

        get "/circles?center_x=9&center_y=9&radius=6&frame_id=#{frame.id}"

        parsed_response = JSON.parse(response.body)
        ids = parsed_response.map { |c| c['id'] }

        expect(parsed_response.size).to eq(2)
        expect(ids).to include(second_circle.id, third_circle.id)
        expect(ids).not_to include(fourth_circle.id)
      end
    end
  end

  describe "PUT /circles/:id" do
    context "with valid parameters" do
      let(:new_attributes) { { center_x: 11, center_y: 11 } }

      it "updates the requested circle" do
        put "/circles/#{circle.id}", params: { circle: new_attributes }

        circle.reload

        expect(circle.center_x).to eq(11)
      end

      it "returns a 200 status" do
        put "/circles/#{circle.id}", params: { circle: new_attributes }

        expect(response).to have_http_status(:ok)
      end
    end

    context "with invalid parameters" do
      let(:invalid_attributes) { { center_x: 100, center_y: 100 } }

      it "does not update the circle" do
        put "/circles/#{circle.id}", params: { circle: invalid_attributes }

        circle.reload

        expect(circle.center_x).not_to eq(100)
      end

      it "returns a 422 status" do
        put "/circles/#{circle.id}", params: { circle: invalid_attributes }

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "DELETE /circles/:id" do
    it "destroys the requested circle" do
      new_circle = create(:circle, frame: frame, center_x: 3, center_y: 3, diameter: 2)

      expect { delete "/circles/#{new_circle.id}" }.to change(Circle, :count).by(-1)
    end

    it "returns a 204 status" do
      delete "/circles/#{circle.id}"

      expect(response).to have_http_status(:no_content)
    end
  end

  describe "POST /frames/:frame_id/circles" do
    let(:valid_circle_attributes) { { circle: { center_x: 5, center_y: 5, diameter: 2 } } }

    it "creates a new circle for the given frame" do
      expect {
        post "/frames/#{frame.id}/circles", params: valid_circle_attributes
      }.to change(frame.circles, :count).by(1)
    end

    it "returns a 201 status" do
      post "/frames/#{frame.id}/circles", params: valid_circle_attributes

      expect(response).to have_http_status(:created)
    end

    it "returns a 422 status for invalid circle data" do
      overlapping_attributes = { circle: { center_x: circle.center_x, center_y: circle.center_y, diameter: circle.diameter } }

      post "/frames/#{frame.id}/circles", params: overlapping_attributes

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
