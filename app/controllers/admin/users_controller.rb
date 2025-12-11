class Admin::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :check_admin
  before_action :set_user, only: [:edit, :update, :destroy]

  def index
    @users = User.includes(:employee).order(:email)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.password = params[:user][:password] if params[:user][:password].present?
    @user.password_confirmation = params[:user][:password_confirmation] if params[:user][:password_confirmation].present?

    if @user.save
      redirect_to admin_users_path, notice: "User created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if params[:user][:password].present?
      if @user.update(user_params)
        redirect_to admin_users_path, notice: "User updated successfully"
      else
        render :edit, status: :unprocessable_entity
      end
    else
      # Update without password
      if @user.update(user_params.except(:password, :password_confirmation))
        redirect_to admin_users_path, notice: "User updated successfully"
      else
        render :edit, status: :unprocessable_entity
      end
    end
  end

  def destroy
    if @user == current_user
      redirect_to admin_users_path, alert: "You cannot delete your own account"
    elsif @user.employee.present?
      redirect_to admin_users_path, alert: "Cannot delete user with employee profile. Delete employee profile first."
    else
      @user.destroy
      redirect_to admin_users_path, notice: "User deleted successfully"
    end
  end

  private

  def check_admin
    unless current_user.admin?
      redirect_to root_path, alert: "Access denied. Admin access required."
    end
  end

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role)
  end
end
