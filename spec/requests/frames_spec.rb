require 'swagger_helper'

RSpec.describe "Frames API", type: :request do
  path '/frames' do
    post 'Creates a frame' do
      tags 'Frames'
      consumes 'application/json'

      parameter name: :frame_params, in: :body, schema: {
        type: :object,
        properties: {
          frame: {
            type: :object,
            properties: {
              center_x: { type: :number, format: :float, example: 10.0 },
              center_y: { type: :number, format: :float, example: 10.0 },
              width: { type: :number, format: :float, example: 20.0 },
              height: { type: :number, format: :float, example: 20.0 },
              circles_attributes: {
                type: :array,
                items: {
                  type: :object,
                  properties: {
                    center_x: { type: :number, format: :float, example: 10.0 },
                    center_y: { type: :number, format: :float, example: 10.0 },
                    diameter: { type: :number, format: :float, example: 5.0 }
                  }
                },
                optional: true
              }
            },
            required: [ 'center_x', 'center_y', 'width', 'height' ]
          }
        }
      }

      response '201', 'frame created' do
        let(:frame_params) { { frame: { center_x: 10, center_y: 10, width: 20, height: 20 } } }

        run_test! do |response|
          data = JSON.parse(response.body)
          expect(data['id']).to be_a(Integer)
        end
      end

      response '422', 'invalid request' do
        let(:frame_params) { { frame: { width: nil } } }

        run_test!
      end
    end
  end

  path '/frames/{id}' do
    parameter name: 'id', in: :path, type: :string, description: 'ID of the frame'

    get 'Retrieves a frame' do
      tags 'Frames'
      produces 'application/json'

      response '200', 'frame found' do
        schema type: :object,
               properties: {
                 id: { type: :integer },
                 center_x: { type: :string, format: 'decimal', example: '10.0' },
                 center_y: { type: :string, format: 'decimal', example: '10.0' },
                 width: { type: :string, format: 'decimal', example: '10.0' },
                 height: { type: :string, format: 'decimal', example: '10.0' },
                 metrics: {
                   type: :object,
                   properties: {
                     total_circles: { type: :integer },
                     topmost_circle_y: { type: :number },
                     bottommost_circle_y: { type: :number },
                     leftmost_circle_x: { type: :number },
                     rightmost_circle_x: { type: :number }
                   }
                 }
               }

        let(:id) { create(:frame).id }

        run_test!
      end

      response '404', 'frame not found' do
        let(:id) { 'invalid' }

        run_test!
      end
    end

    delete 'Deletes a frame' do
      tags 'Frames'

      response '204', 'frame deleted successfully' do
        let(:id) { create(:frame).id }

        run_test!
      end

      response '422', 'frame has associated circles' do
        let(:frame_with_circles) { create(:frame) }
        before { create(:circle, frame: frame_with_circles) }
        let(:id) { frame_with_circles.id }

        run_test!
      end
    end
  end
end
