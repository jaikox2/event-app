require "test_helper"

class BookingTest < ActiveSupport::TestCase
  test "is invalid without an email" do
    booking = Booking.new(email: nil, quantity: 1, event_id: 1)
    assert_not booking.valid?
    assert_includes booking.errors[:email], "can't be blank"
  end

  test "is invalid without a quantity" do
    booking = Booking.new(email: "padmin@padmin.com", quantity: nil, event_id: 1)
    assert_not booking.valid?
    assert_includes booking.errors[:quantity], "can't be blank"
  end

  test "is invalid with a non-integer quantity" do
    booking = Booking.new(email: "padmin@padmin.com", quantity: "not_a_number", event_id: 1)
    assert_not booking.valid?
    assert_includes booking.errors[:quantity], "is not a number"
  end

  test "is invalid with a quantity of zero" do
    booking = Booking.new(email: "padmin@padmin.com", quantity: 0, event_id: 1)
    assert_not booking.valid?
    assert_includes booking.errors[:quantity], "must be greater than 0"
  end

  test "is invalid with an improperly formatted email" do
    booking = Booking.new(email: "invalid_email", quantity: 1, event_id: 1)
    assert_not booking.valid?
    assert_includes booking.errors[:email], "is invalid"
  end

  test "is valid with valid attributes" do
    event = Event.create!(name: "Test Event", date: Date.today, capacity: 10)
    booking = Booking.new(email: "padmin@padmin.com", quantity: 1, event: event)
    assert booking.valid?
  end
end
