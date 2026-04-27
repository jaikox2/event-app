class Ticket < ApplicationRecord
  belongs_to :booking
  belongs_to :event

  before_create :auto_generate_barcode

  def auto_generate_barcode
    self.barcode = SecureRandom.uuid
  end
end
