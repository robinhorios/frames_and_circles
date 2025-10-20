  require 'rails_helper'

RSpec.describe "frames requests", type: :request do
  describe "POST /frames" do
    context "with valid parameters" do
      let(:valid_attributes) { { frame: { center_x: 10, center_y: 10, width: 20, height: 20 } } }

      it "creates a new frame" do
        expect { post "/frames", params: valid_attributes }.to change(Frame, :count).by(1)
      end

      it "returns a 201 status" do
        post "/frames", params: valid_attributes

        expect(response).to have_http_status(:created)
      end
    end

    context "with invalid attributes" do
      let(:invalid_attributes) { { frame: { center_x: 10, center_y: 10, height: 20 } } }

      it "doesn't create a new Frame" do
        expect { post "/frames", params: invalid_attributes }.to change(Frame, :count).by(0)
      end

      it "returns a 422 status" do
        post "/frames", params: invalid_attributes

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end

    context "with nested circles" do
      let(:nested_attributes) do
        {
          frame: {
            center_x: 50, center_y: 50, width: 100, height: 100, circles_attributes: [
              { center_x: 50, center_y: 50, diameter: 10 },
              { center_x: 70, center_y: 70, diameter: 10 }
            ]
          }
        }
      end

      it "creates a frame and associated circles" do
        expect {
          post "/frames", params: nested_attributes
        }.to change(Frame, :count).by(1).and change(Circle, :count).by(2)
        expect(response).to have_http_status(:created)
      end
    end
  end

  describe "GET /frames/:id" do
    let!(:frame) { create(:frame) }

    it "returns a 200 status, frame data and circle metrics" do
      get "/frames/#{frame.id}"

      json_response = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json_response['id']).to eq(frame.id)
      expect(json_response).to have_key('circle_metrics')
    end
  end

  describe "DELETE /frames/:id" do
    context "when the frame has no circles" do
      let!(:frame) { create(:frame) }

      it "deletes the frame" do
        expect { delete "/frames/#{frame.id}" }.to change(Frame, :count).by(-1)
      end

      it "returns a 204 status" do
        delete "/frames/#{frame.id}"
        expect(response).to have_http_status(:no_content)
      end
    end

    context "when the frame has circles" do
      let!(:frame) { create(:frame) }
      let!(:circle) { create(:circle, frame: frame) }

      it "doesn't delete the frame" do
        expect { delete "/frames/#{frame.id}" }.to change(Frame, :count).by(0)
      end

      it "returns a 422 status" do
        delete "/frames/#{frame.id}"

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end
end
