# frozen_string_literal: true

require 'rails_helper'

RSpec.configure do |config|
  config.openapi_root = Rails.root.join('swagger').to_s
  config.openapi_specs = {
    'v1/swagger.yaml' => {
      openapi: '3.0.1',
      info: {
        title: 'API V1',
        version: 'v1'
      },
      paths: {},
      servers: [
        {
          url: 'http://{defaultHost}',
          variables: {
            defaultHost: {
              default: 'localhost:3000'
            }
          }
        }
      ],
      components: {
        schemas: {
          circle: {
            type: :object,
            properties: {
              id: { type: :integer },
              center_x: { type: :string, format: 'decimal' },
              center_y: { type: :string, format: 'decimal' },
              diameter: { type: :string, format: 'decimal' },
              frame_id: { type: :integer }
            },
            required: [ 'id', 'center_x', 'center_y', 'diameter', 'frame_id' ]
          }
        }
      }
    }
  }
  config.openapi_format = :yaml
end
