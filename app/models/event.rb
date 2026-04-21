class Event < ApplicationRecord
  has_many :bookings

  validates :name, presence: true
  validates :date, presence: true
  validates :capacity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
