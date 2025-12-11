class EmployeeUpdatesController < ApplicationController
  before_action :authenticate_user!
  before_action :check_admin_only
  before_action :set_employee_update, only: [:approve, :reject]

  def index
    @pending_updates = EmployeeUpdate.pending.includes(:employee, :updated_by).order(created_at: :desc)
    @approved_updates = EmployeeUpdate.approved.includes(:employee, :updated_by, :approved_by).order(approved_at: :desc).limit(20)
    @rejected_updates = EmployeeUpdate.rejected.includes(:employee, :updated_by, :approved_by).order(approved_at: :desc).limit(20)
  end

  def approve
    if @employee_update.approve!(current_user)
      redirect_to employee_updates_path, notice: "Update approved and applied successfully"
    else
      redirect_to employee_updates_path, alert: "Error approving update"
    end
  end

  def reject
    reason = params[:reason]
    if @employee_update.reject!(current_user, reason)
      redirect_to employee_updates_path, notice: "Update rejected"
    else
      redirect_to employee_updates_path, alert: "Error rejecting update"
    end
  end

  private

  def check_admin_only
    unless current_user.admin?
      redirect_to root_path, alert: "Access denied. Admin access required."
    end
  end

  def set_employee_update
    @employee_update = EmployeeUpdate.find(params[:id])
  end
end
