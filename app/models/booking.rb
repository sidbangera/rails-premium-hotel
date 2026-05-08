class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :check_in, :check_out, presence: true
  
  validate :check_out_after_check_in
  validate :no_overlapping_bookings
  
  # NEW: Business Logic Limits
  validate :maximum_stay_limit
  validate :active_bookings_limit, on: :create # Only check this when creating a new one, not editing

  private

  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?
    if check_out <= check_in
      errors.add(:check_out, "must be after the check-in date")
    end
  end

  def no_overlapping_bookings
    return if check_in.blank? || check_out.blank?
    
    overlapping_bookings = Booking.where(room_id: room_id)
                                  .where.not(id: id) 
                                  .where("check_in < ? AND check_out > ?", check_out, check_in)

    if overlapping_bookings.exists?
      errors.add(:base, "Sorry, this room is already booked for those dates.")
    end
  end

  # NEW: Enforce a 30-day maximum stay
  def maximum_stay_limit
    return if check_in.blank? || check_out.blank?
    
    # Subtracting dates in Ruby gives the difference in days
    if (check_out - check_in).to_i > 30
      errors.add(:base, "Reservations cannot exceed 30 days. Please contact the front desk for extended stays.")
    end
  end

  # NEW: Prevent users from hoarding rooms
  def active_bookings_limit
    # Count how many bookings this user has where the check-out date is in the future
    active_trips = user.bookings.where("check_out >= ?", Date.today).count
    
    if active_trips >= 3
      errors.add(:base, "You have reached the maximum limit of 3 active reservations per account.")
    end
  end
end