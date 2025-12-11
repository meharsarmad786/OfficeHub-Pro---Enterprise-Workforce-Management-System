class Activity < ApplicationRecord
  belongs_to :employee

  validates :activity_type, presence: true
  validates :description, presence: true
  validates :activity_date, presence: true

  scope :recent, -> { order(activity_date: :desc) }
  scope :by_type, ->(type) { where(activity_type: type) }
  scope :by_employee, ->(employee_id) { where(employee_id: employee_id) }
end
