require "test_helper"

class EventTest < ActiveSupport::TestCase
  test "is invalid without a name" do
    event = Event.new(name: nil, date: Date.today, capacity: 10)
    assert_not event.valid?
    assert_includes event.errors[:name], "can't be blank"
  end

  test "is invalid without a date" do
    event = Event.new(name: "Test Event", date: nil, capacity: 10)
    assert_not event.valid?
    assert_includes event.errors[:date], "can't be blank"
  end

  test "is invalid without a capacity" do
    event = Event.new(name: "Test Event", date: Date.today, capacity: nil)
    assert_not event.valid?
    assert_includes event.errors[:capacity], "can't be blank"
  end

  test "is invalid with a negative capacity" do
    event = Event.new(name: "Test Event", date: Date.today, capacity: -5)
    assert_not event.valid?
    assert_includes event.errors[:capacity], "must be greater than or equal to 0"
  end

  test "is valid with valid attributes" do
    event = Event.new(name: "Test Event", date: Date.today, capacity: 10)
    assert event.valid?
  end
end
