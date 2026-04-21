class BookingsController < ApplicationController
  before_action :set_booking, only: %i[ show destroy ]
  before_action :set_event, only: %i[ create ]

  # GET /bookings
  # GET /bookings.json
  def index
    @bookings = Booking.all
  end

  # GET /bookings/1
  # GET /bookings/1.json
  def show
  end

  # POST /bookings
  # POST /bookings.json
  def create
    @event.with_lock do
      if @event.capacity < booking_params[:quantity].to_i
        render json: { error: "Not enough capacity for this booking" }, status: :unprocessable_entity
        return
      end

        @booking = @event.bookings.new(booking_params)

      if @booking.save
        @event.capacity -= @booking.quantity
        @event.save!

        render :show, status: :created, location: @booking
      else
        render json: @booking.errors, status: :unprocessable_entity
      end
    end
  end

  # DELETE /bookings/1
  # DELETE /bookings/1.json
  def destroy
    @booking.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_booking
      @booking = Booking.find(params[:id])
    end

    def set_event
      @event = Event.find(params[:event_id])
    end

    # Only allow a list of trusted parameters through.
    def booking_params
      params.require(:booking).permit(:email, :quantity)
    end
end
