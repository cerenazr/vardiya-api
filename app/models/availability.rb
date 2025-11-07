class Availability < ApplicationRecord
  belongs_to :user
  validates :day_of_week, inclusion: { in: 0..6 }
  validates :start_time, :end_time, presence: true
  validate :ends_after_start

  private
  def ends_after_start
    return if start_time.blank? || end_time.blank?
    errors.add(:end_time, "must be after start_time") if end_time <= start_time
  end
end

