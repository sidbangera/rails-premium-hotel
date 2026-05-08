class BookingsController < ApplicationController
  # Devise magic: Forces users to log in before they can book!
  before_action :authenticate_user!

  def new
    # 1. Find the specific room they clicked on
    @room = Room.find(params[:room_id])
    
    # 2. Create an empty booking attached to that room
    @booking = @room.bookings.new
  end

  def create
    @room = Room.find(params[:room_id])
    
    # Securely grab the form data, attach it to the current logged-in user and the room
    @booking = @room.bookings.new(booking_params)
    @booking.user = current_user
    @booking.status = "Confirmed" # Hardcoding for MVP

    if @booking.save
      redirect_to root_path, notice: "Reservation Confirmed! Welcome to The Ananda Heritage."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # Find the specific booking for the logged-in user
    @booking = current_user.bookings.find(params[:id])
    @room = @booking.room # We need the room to display the price math!
  end

  def update
    @booking = current_user.bookings.find(params[:id])
    @room = @booking.room
    
    if @booking.update(booking_params)
      redirect_to dashboard_path, notice: "Reservation dates successfully updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    # Securely find the booking ONLY if it belongs to the current user
    @booking = current_user.bookings.find(params[:id])
    
    # Delete it from the database
    @booking.destroy
    
    redirect_to dashboard_path, notice: "Reservation successfully cancelled."
  end

  private

  # Security: Only allow specific data through the form
  def booking_params
    params.require(:booking).permit(:check_in, :check_out)
  end
end