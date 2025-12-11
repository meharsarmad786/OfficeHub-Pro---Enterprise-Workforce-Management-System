class Attendance < ApplicationRecord
  belongs_to :employee

  validates :date, presence: true
  validates :status, inclusion: { in: %w[present absent late half_day] }, allow_nil: true
  validate :check_out_after_check_in

  before_validation :set_default_status, on: :create

  scope :today, -> { where(date: Date.today) }
  scope :this_month, -> { where(date: Date.today.beginning_of_month..Date.today.end_of_month) }
  scope :by_employee, ->(employee_id) { where(employee_id: employee_id) }

  def working_hours
    return 0 unless check_in && check_out
    ((check_out - check_in) / 1.hour).round(2)
  end

  private

  def set_default_status
    self.status ||= 'present' if check_in.present?
  end

  def check_out_after_check_in
    if check_out.present? && check_in.present? && check_out < check_in
      errors.add(:check_out, "must be after check in time")
    end
  end
end
