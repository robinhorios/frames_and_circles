module Frames
  class CirclesController < ApplicationController
    def create
      frame = Frame.find(params[:frame_id])
      @circle = frame.circles.new(circle_params)

      if @circle.save
        render json: @circle, status: :created
      else
        render json: @circle.errors, status: :unprocessable_entity
      end
    end

    private

    def circle_params
      params.require(:circle).permit(:center_x, :center_y, :diameter)
    end
  end
end
