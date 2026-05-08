class Admin::BookingsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin

  def destroy
    @booking = Booking.find(params[:id])
    @booking.destroy
    redirect_to admin_root_path, notice: "Reservation was successfully deleted."
  end

  private

  def require_admin
    unless current_user.admin?
      redirect_to root_path, alert: "You are not authorized to access this page."
    end
  end
end