class FramesController < ApplicationController
  def show
    @frame = fetch_frame

    render json: @frame.as_json.merge(circle_metrics: @frame.circle_metrics)
  end

  def create
    @frame = Frame.new(frame_params)

    if @frame.save
      render json: @frame, status: :created
    else
      render json: @frame.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @frame = fetch_frame

    if @frame.circles.any?
      render json: { error: "cannot delete a frame with associated circles" }, status: :unprocessable_entity

      return
    end

    @frame.destroy

    head :no_content
  end

  private

  def fetch_frame
    Frame.find(params[:id])
  end

  def frame_params
    params.require(:frame).permit(
      :center_x,
      :center_y,
      :width,
      :height,
      circles_attributes: [ :center_x, :center_y, :diameter ]
    )
  end
end
