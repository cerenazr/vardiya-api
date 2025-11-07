class Shift < ApplicationRecord
  has_many :shift_assignments, dependent: :destroy
  has_many :users, through: :shift_assignments

  validates :title, :location, :starts_at, :ends_at, presence: true
  validate :ends_after_start

  private
  def ends_after_start
    return if starts_at.blank? || ends_at.blank?
    errors.add(:ends_at, "must be after starts_at") if ends_at <= starts_at
  end
end

