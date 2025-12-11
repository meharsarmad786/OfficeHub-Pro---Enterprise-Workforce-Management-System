class PaySlipsController < ApplicationController
  before_action :require_employee
  before_action :set_pay_slip, only: [:show]

  def index
    @pay_slips = current_employee.pay_slips.order(year: :desc, month: :desc).limit(50)
  end

  def show
  end

  private

  def set_pay_slip
    @pay_slip = current_employee.pay_slips.find(params[:id])
  end
end
