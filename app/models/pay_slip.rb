class PaySlip < ApplicationRecord
  belongs_to :employee

  validates :month, presence: true, inclusion: { in: 1..12 }
  validates :year, presence: true
  validates :base_salary, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :allowances, :deductions, numericality: { greater_than_or_equal_to: 0 }
  validates :status, inclusion: { in: %w[pending generated sent] }
  validates :month, uniqueness: { scope: [:year, :employee_id], message: "pay slip already exists for this month and year" }

  before_save :calculate_net_salary

  scope :by_month_year, ->(month, year) { where(month: month, year: year) }
  scope :by_employee, ->(employee_id) { where(employee_id: employee_id) }

  private

  def calculate_net_salary
    self.net_salary = base_salary + (allowances || 0) - (deductions || 0)
  end
end
