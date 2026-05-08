class Admin::DashboardController < ApplicationController
  # 1. Must be logged in
  before_action :authenticate_user!
  
  # 2. Must be an admin (Our custom bouncer)
  before_action :require_admin

  def index
    # The admin gets to see EVERY booking, ordered by newest first
    @all_bookings = Booking.includes(:user, :room).order(created_at: :desc)
    
    # Let's give the admin some quick stats!
    @total_revenue = @all_bookings.joins(:room).sum('rooms.price_per_night * (bookings.check_out - bookings.check_in)')
    @active_bookings_count = @all_bookings.where("check_out >= ?", Date.today).count
  end

  private

  def require_admin
    unless current_user.admin?
      # Kick them back to the homepage with an error if they try to sneak in
      redirect_to root_path, alert: "You are not authorized to access this page."
    end
  end
end