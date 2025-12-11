class ProfilesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_employee

  def show
    @employee = current_employee
    @user = current_user
  end

  def edit
    @employee = current_employee
    @user = current_user
  end

  def update
    @employee = current_employee
    @user = current_user

    # Employees can only update their own basic info (not salary, department, position)
    if @employee.update(profile_params)
      redirect_to profile_path, notice: "Profile updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:employee).permit(:first_name, :last_name, :phone, :email)
  end
end
