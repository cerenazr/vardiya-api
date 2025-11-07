class ShiftAssignment < ApplicationRecord
  belongs_to :user
  belongs_to :shift

  validates :user_id, uniqueness: { scope: :shift_id }
end

