class Booking < ApplicationRecord
  belongs_to :event

  validates :email, presence: true
  validates :quantity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
