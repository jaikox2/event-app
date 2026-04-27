class TicketsController < ApplicationController
  def check_in
    @ticket = Ticket.includes(:event, :booking).find_by(barcode: params[:barcode])

    if @ticket.nil?
      render json: { error: "Ticket not found" }, status: :not_found
      return
    end

    if @ticket.check_in_timestamp.present?
      render json: { error: "Ticket has already been checked in" }, status: :unprocessable_entity
      return
    end

    @ticket.update!(check_in_timestamp: Time.current)

    render :success, status: :ok
  end
end
