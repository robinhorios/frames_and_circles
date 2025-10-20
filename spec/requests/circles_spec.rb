require 'swagger_helper'

RSpec.describe "Circles API", type: :request do
  let!(:frame) { create(:frame) }
  let!(:circle) { create(:circle, frame: frame) }

  path '/circles' do
    get 'Lists or searches for circles' do
      tags 'Circles'
      produces 'application/json'
      parameter name: :center_x, in: :query, type: :number, required: false
      parameter name: :center_y, in: :query, type: :number, required: false
      parameter name: :radius, in: :query, type: :number, required: false
      parameter name: :frame_id, in: :query, type: :integer, required: false

      response '200', 'successful' do
        schema type: :array, items: { '$ref' => '#/components/schemas/circle' }

        run_test!
      end
    end
  end

  path '/circles/{id}' do
    parameter name: :id, in: :path, type: :string, description: 'ID of the circle'

    put 'Updates a circle' do
      tags 'Circles'
      consumes 'application/json'
      parameter name: :circle_params, in: :body, schema: {
        type: :object,
        properties: {
          circle: {
            type: :object,
            properties: {
              center_x: { type: :number, format: :float, example: 11.0 },
              center_y: { type: :number, format: :float, example: 11.0 }
            }
          }
        }
      }

      response '200', 'circle updated' do
        let(:id) { circle.id }
        let(:circle_params) { { circle: { center_x: 11.0 } } }

        run_test!
      end

      response '422', 'invalid request' do
        let(:id) { circle.id }
        let(:circle_params) { { circle: { center_x: 100.0 } } }

        run_test!
      end
    end

    delete 'Deletes a circle' do
      tags 'Circles'

      response '204', 'circle deleted' do
        let(:id) { create(:circle, frame: frame, center_x: 1, center_y: 1, diameter: 1).id }

        run_test!
      end
    end
  end

  path '/frames/{frame_id}/circles' do
    parameter name: :frame_id, in: :path, type: :string, description: 'ID of the frame'

    post 'Creates a circle in a frame' do
      tags 'Circles'
      consumes 'application/json'
      parameter name: :circle_params, in: :body, schema: {
        type: :object,
        properties: {
          circle: {
            type: :object,
            properties: {
              center_x: { type: :number, format: :float, example: 5.0 },
              center_y: { type: :number, format: :float, example: 5.0 },
              diameter: { type: :number, format: :float, example: 2.0 }
            }
          }
        }
      }

      response '201', 'circle created' do
        let(:frame_id) { frame.id }
        let(:circle_params) { { circle: { center_x: 5, center_y: 5, diameter: 2 } } }

        run_test!
      end

      response '422', 'invalid request' do
        let(:frame_id) { frame.id }
        let(:circle_params) { { circle: { center_x: circle.center_x, center_y: circle.center_y, diameter: circle.diameter } } }

        run_test!
      end
    end
  end
end
