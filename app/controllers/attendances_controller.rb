class AttendancesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_employee, except: [:index, :show]
  before_action :set_attendance, only: [:show, :update]

  def index
    if current_user.admin? || current_user.hr?
      # Admin/HR can see all attendances
      @attendances = Attendance.includes(:employee).order(date: :desc, created_at: :desc).limit(100)
      @month_attendances = Attendance.this_month.includes(:employee).order(date: :desc)
      @is_admin_view = true
    else
      # Regular employees see only their own
      require_employee
      @attendances = current_employee.attendances.order(date: :desc).limit(50)
      @month_attendances = current_employee.attendances.this_month.order(date: :desc)
      @is_admin_view = false
    end
  end

  def show
  end

  def check_in
    @attendance = current_employee.attendances.find_or_initialize_by(date: Date.today)
    
    if @attendance.check_in.present?
      redirect_to dashboard_path, alert: "You have already checked in today"
      return
    end
    
    @attendance.check_in = Time.current
    @attendance.status = determine_status(@attendance.check_in)
    
    if @attendance.save
      Activity.create!(
        employee: current_employee,
        activity_type: 'check_in',
        description: "Checked in at #{@attendance.check_in.strftime('%I:%M %p')}",
        activity_date: Time.current
      )
      redirect_to dashboard_path, notice: "Successfully checked in at #{@attendance.check_in.strftime('%I:%M %p')}"
    else
      redirect_to dashboard_path, alert: "Error checking in: #{@attendance.errors.full_messages.join(', ')}"
    end
  end

  def check_out
    @attendance = current_employee.attendances.find_by(date: Date.today)
    
    unless @attendance
      redirect_to dashboard_path, alert: "Please check in first"
      return
    end
    
    if @attendance.check_out.present?
      redirect_to dashboard_path, alert: "You have already checked out today"
      return
    end
    
    @attendance.check_out = Time.current
    
    if @attendance.save
      Activity.create!(
        employee: current_employee,
        activity_type: 'check_out',
        description: "Checked out at #{@attendance.check_out.strftime('%I:%M %p')}. Working hours: #{@attendance.working_hours}",
        activity_date: Time.current
      )
      redirect_to dashboard_path, notice: "Successfully checked out at #{@attendance.check_out.strftime('%I:%M %p')}"
    else
      redirect_to dashboard_path, alert: "Error checking out: #{@attendance.errors.full_messages.join(', ')}"
    end
  end

  def update
    if @attendance.update(attendance_params)
      redirect_to @attendance, notice: "Attendance updated successfully"
    else
      render :show, status: :unprocessable_entity
    end
  end

  private

  def set_attendance
    if current_user.admin? || current_user.hr?
      @attendance = Attendance.find(params[:id])
    else
      @attendance = current_employee.attendances.find(params[:id])
    end
  end

  def attendance_params
    params.require(:attendance).permit(:notes, :status)
  end

  def determine_status(check_in_time)
    # Consider late if check-in is after 9:30 AM
    check_in_time.hour > 9 || (check_in_time.hour == 9 && check_in_time.min > 30) ? 'late' : 'present'
  end
end
