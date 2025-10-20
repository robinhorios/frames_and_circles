class CirclesController < ApplicationController
  def index
    @circles = Circle.all

    if params[:center_x] && params[:center_y] && params[:radius]
      @circles = @circles.specified_radius(
        params[:center_x],
        params[:center_y],
        params[:radius],
      )
    end

    @circles = @circles.where(frame_id: params[:frame_id]) if params[:frame_id]

    render json: @circles
  end

  def update
    @circle = fetch_circle

    if @circle.update(circle_params)
      render json: @circle
    else
      render json: @circle.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @circle = fetch_circle

    @circle.destroy

    head :no_content
  end

  private

  def fetch_circle
    Circle.find(params[:id])
  end

  def circle_params
    params.require(:circle).permit(:center_x, :center_y, :diameter)
  end
end
