class TimeOffRequest < ApplicationRecord
  belongs_to :user
  validates :start_date, :end_date, presence: true
  validates :status, inclusion: { in: %w[pending approved rejected] }
end

