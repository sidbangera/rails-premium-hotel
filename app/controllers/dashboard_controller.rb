class DashboardController < ApplicationController
  # Force users to log in to see their trips
  before_action :authenticate_user!

  def index
    # Grab only the bookings that belong to the person currently logged in, ordered by date
    @bookings = current_user.bookings.order(check_in: :asc)
  end
end