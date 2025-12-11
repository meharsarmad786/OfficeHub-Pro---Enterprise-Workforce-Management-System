class EmployeeUpdate < ApplicationRecord
  belongs_to :employee
  belongs_to :updated_by, class_name: 'User'
  belongs_to :approved_by, class_name: 'User', optional: true

  validates :field_name, :new_value, presence: true
  validates :status, inclusion: { in: %w[pending approved rejected] }

  scope :pending, -> { where(status: 'pending') }
  scope :approved, -> { where(status: 'approved') }
  scope :rejected, -> { where(status: 'rejected') }
  scope :by_employee, ->(employee_id) { where(employee_id: employee_id) }

  def approve!(admin_user)
    update!(
      status: 'approved',
      approved_by: admin_user,
      approved_at: Time.current
    )
    apply_change
  end

  def reject!(admin_user, reason = nil)
    update!(
      status: 'rejected',
      approved_by: admin_user,
      approved_at: Time.current,
      notes: reason
    )
  end

  private

  def apply_change
    case field_name
    when 'salary'
      employee.update!(salary: new_value.to_f)
    when 'department'
      employee.update!(department: new_value)
    when 'position'
      employee.update!(position: new_value)
    when 'status'
      employee.update!(status: new_value)
    when 'phone'
      employee.update!(phone: new_value)
    when 'email'
      employee.update!(email: new_value)
    end
  end
end
