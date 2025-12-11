class DashboardController < ApplicationController
  before_action :require_employee
  
  def index
    @employee = current_employee
    @is_admin = current_user.admin?
    @current_time = Time.current
    
    # Employee-specific data
    @today_attendance = @employee.attendances.today.first
    @month_attendances = @employee.attendances.this_month
    @recent_activities = @employee.activities.recent.limit(5)
    @recent_pay_slips = @employee.pay_slips.order(year: :desc, month: :desc).limit(3)
    
    # Statistics for employee
    @present_days = @month_attendances.where(status: 'present').count
    @absent_days = @month_attendances.where(status: 'absent').count
    @late_days = @month_attendances.where(status: 'late').count
    @total_working_hours = @month_attendances.sum { |a| a.working_hours }
    
    # Chart data for attendance (last 7 days)
    @attendance_chart_data = prepare_attendance_chart_data
    
    # Admin-specific data
    if @is_admin
      @all_employees = Employee.active.count
      @total_attendances_today = Attendance.today.count
      @present_today = Attendance.today.where(status: 'present').count
      @absent_today = Attendance.today.where(status: 'absent').count
      @all_month_attendances = Attendance.this_month
      @all_present_days = @all_month_attendances.where(status: 'present').count
      @all_absent_days = @all_month_attendances.where(status: 'absent').count
      @all_late_days = @all_month_attendances.where(status: 'late').count
      @pending_approvals_count = EmployeeUpdate.pending.count
      
      # Admin chart data
      @admin_attendance_chart_data = prepare_admin_attendance_chart_data
      @department_chart_data = prepare_department_chart_data
    end
  end
  
  private
  
  def prepare_attendance_chart_data
    last_7_days = (6.days.ago.to_date..Date.today).to_a
    labels = last_7_days.map { |d| d.strftime('%a %d') }
    data = last_7_days.map do |date|
      attendance = @employee.attendances.find_by(date: date)
      attendance&.working_hours || 0
    end
    { labels: labels, data: data }
  end
  
  def prepare_admin_attendance_chart_data
    last_7_days = (6.days.ago.to_date..Date.today).to_a
    labels = last_7_days.map { |d| d.strftime('%a %d') }
    present_data = last_7_days.map do |date|
      Attendance.where(date: date, status: 'present').count
    end
    absent_data = last_7_days.map do |date|
      Attendance.where(date: date, status: 'absent').count
    end
    late_data = last_7_days.map do |date|
      Attendance.where(date: date, status: 'late').count
    end
    { labels: labels, present: present_data, absent: absent_data, late: late_data }
  end
  
  def prepare_department_chart_data
    departments = Employee.active.group(:department).count
    { labels: departments.keys, data: departments.values }
  end
end
