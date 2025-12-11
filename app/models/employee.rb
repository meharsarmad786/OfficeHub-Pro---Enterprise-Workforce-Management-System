class Employee < ApplicationRecord
  belongs_to :user, optional: true
  has_many :attendances, dependent: :destroy
  has_many :pay_slips, dependent: :destroy
  has_many :activities, dependent: :destroy
  has_many :employee_updates, dependent: :destroy

  validates :employee_id, uniqueness: true, allow_nil: true
  validates :first_name, :last_name, :email, :department, :position, presence: true
  validates :salary, presence: true, numericality: { greater_than: 0 }
  validates :status, inclusion: { in: %w[active inactive terminated] }

  before_validation :generate_employee_id, on: :create

  scope :active, -> { where(status: 'active') }
  
  def full_name
    "#{first_name} #{last_name}"
  end
  
  def pending_updates
    employee_updates.pending
  end
  
  private
  
  def generate_employee_id
    return if employee_id.present?
    
    # Find the highest EMP number by getting all EMP IDs and finding max
    emp_ids = Employee.where("employee_id LIKE 'EMP%'").pluck(:employee_id)
    max_num = 0
    
    emp_ids.each do |id|
      match = id.match(/EMP(\d+)/)
      if match
        num = match[1].to_i
        max_num = num if num > max_num
      end
    end
    
    next_num = max_num + 1
    self.employee_id = "EMP#{next_num.to_s.rjust(3, '0')}"
  end
end
