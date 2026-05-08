puts "Cleaning the database..."
Booking.destroy_all
Room.destroy_all
User.destroy_all

puts "Creating the Admin User..."
admin = User.create!(
  email: 'admin@premiumhotel.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: 'admin'
)

puts "Creating a Test Guest..."
guest = User.create!(
  email: 'guest@premiumhotel.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: 'user'
)

puts "Building the Rooms..."
Room.create!(
  room_number: '101',
  room_type: 'Deluxe King',
  capacity: 2,
  price_per_night: 8500.00,
  description: 'A gorgeous, minimalist room featuring a king-size bed, luxury linens, and a walk-in rain shower. Perfect for solo travelers or couples.'
)

Room.create!(
  room_number: '201',
  room_type: 'Ocean View Suite',
  capacity: 2,
  price_per_night: 14500.00,
  description: 'Wake up to the sound of the waves. Features a private balcony, a deep soaking tub, and floor-to-ceiling windows.'
)

Room.create!(
  room_number: '301',
  room_type: 'Executive Penthouse',
  capacity: 6,
  price_per_night: 45000.00,
  description: 'Unrivaled luxury. Includes three bedrooms, a private lounge, a dedicated concierge, and panoramic city views.'
)

puts "Done! 🏨 Your hotel is ready."