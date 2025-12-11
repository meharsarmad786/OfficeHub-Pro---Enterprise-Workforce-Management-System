# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create Admin User
admin_user = User.find_or_create_by!(email: 'admin@office.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.role = :admin
end

# Create Admin Employee Profile
admin_emp = Employee.find_or_create_by!(user: admin_user) do |e|
  e.employee_id = 'ADMIN001'
  e.first_name = 'Admin'
  e.last_name = 'User'
  e.email = 'admin@office.com'
  e.phone = '555-0001'
  e.department = 'Administration'
  e.position = 'System Administrator'
  e.hire_date = Date.today - 2.years
  e.salary = 100000.00
  e.status = 'active'
end

# Create HR User
hr_user = User.find_or_create_by!(email: 'hr@office.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.role = :hr
end

# Create HR Employee Profile
hr_emp = Employee.find_or_create_by!(user: hr_user) do |e|
  e.employee_id = 'HR001'
  e.first_name = 'HR'
  e.last_name = 'Manager'
  e.email = 'hr@office.com'
  e.phone = '555-0002'
  e.department = 'Human Resources'
  e.position = 'HR Manager'
  e.hire_date = Date.today - 1.year
  e.salary = 90000.00
  e.status = 'active'
end

# Create Sample Employee Users
employee1 = User.find_or_create_by!(email: 'john.doe@office.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.role = :employee
end

employee2 = User.find_or_create_by!(email: 'jane.smith@office.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.role = :employee
end

# Create Employee Profiles
emp1 = Employee.find_or_create_by!(user: employee1) do |e|
  e.employee_id = 'EMP001'
  e.first_name = 'John'
  e.last_name = 'Doe'
  e.email = 'john.doe@office.com'
  e.phone = '555-0101'
  e.department = 'Engineering'
  e.position = 'Software Developer'
  e.hire_date = Date.today - 1.year
  e.salary = 75000.00
  e.status = 'active'
end

emp2 = Employee.find_or_create_by!(user: employee2) do |e|
  e.employee_id = 'EMP002'
  e.first_name = 'Jane'
  e.last_name = 'Smith'
  e.email = 'jane.smith@office.com'
  e.phone = '555-0102'
  e.department = 'Marketing'
  e.position = 'Marketing Manager'
  e.hire_date = Date.today - 6.months
  e.salary = 85000.00
  e.status = 'active'
end

# Create Sample Attendances for this month
(1..Date.today.day).each do |day|
  date = Date.new(Date.today.year, Date.today.month, day)
  next if date > Date.today || date.saturday? || date.sunday?
  
  Attendance.find_or_create_by!(employee: admin_emp, date: date) do |a|
    a.check_in = date.to_time.change(hour: 9, min: rand(0..10))
    a.check_out = date.to_time.change(hour: 17, min: rand(0..20))
    a.status = 'present'
  end
  
  Attendance.find_or_create_by!(employee: hr_emp, date: date) do |a|
    a.check_in = date.to_time.change(hour: 9, min: rand(0..10))
    a.check_out = date.to_time.change(hour: 17, min: rand(0..20))
    a.status = 'present'
  end
  
  Attendance.find_or_create_by!(employee: emp1, date: date) do |a|
    a.check_in = date.to_time.change(hour: 9, min: rand(0..15))
    a.check_out = date.to_time.change(hour: 17, min: rand(0..30))
    a.status = a.check_in.hour > 9 || (a.check_in.hour == 9 && a.check_in.min > 30) ? 'late' : 'present'
  end
  
  Attendance.find_or_create_by!(employee: emp2, date: date) do |a|
    a.check_in = date.to_time.change(hour: 9, min: rand(0..10))
    a.check_out = date.to_time.change(hour: 17, min: rand(0..20))
    a.status = 'present'
  end
end

# Create Sample Pay Slips
last_month = Date.today.last_month
PaySlip.find_or_create_by!(employee: admin_emp, month: last_month.month, year: last_month.year) do |ps|
  ps.base_salary = admin_emp.salary
  ps.allowances = 1000.00
  ps.deductions = 300.00
  ps.status = 'generated'
  ps.generated_at = Time.current
end

PaySlip.find_or_create_by!(employee: hr_emp, month: last_month.month, year: last_month.year) do |ps|
  ps.base_salary = hr_emp.salary
  ps.allowances = 800.00
  ps.deductions = 280.00
  ps.status = 'generated'
  ps.generated_at = Time.current
end

PaySlip.find_or_create_by!(employee: emp1, month: last_month.month, year: last_month.year) do |ps|
  ps.base_salary = emp1.salary
  ps.allowances = 500.00
  ps.deductions = 200.00
  ps.status = 'generated'
  ps.generated_at = Time.current
end

PaySlip.find_or_create_by!(employee: emp2, month: last_month.month, year: last_month.year) do |ps|
  ps.base_salary = emp2.salary
  ps.allowances = 600.00
  ps.deductions = 250.00
  ps.status = 'generated'
  ps.generated_at = Time.current
end

# Create Sample Activities
Activity.find_or_create_by!(employee: admin_emp, activity_type: 'meeting', activity_date: 1.day.ago) do |a|
  a.description = 'System maintenance and updates'
end

Activity.find_or_create_by!(employee: hr_emp, activity_type: 'meeting', activity_date: 2.days.ago) do |a|
  a.description = 'Employee review meeting'
end

Activity.find_or_create_by!(employee: emp1, activity_type: 'meeting', activity_date: 2.days.ago) do |a|
  a.description = 'Team standup meeting'
end

Activity.find_or_create_by!(employee: emp2, activity_type: 'training', activity_date: 1.week.ago) do |a|
  a.description = 'Completed marketing certification course'
end

puts "Seeds completed successfully!"
puts "Admin user: admin@office.com / password123"
puts "HR user: hr@office.com / password123"
puts "Employee 1: john.doe@office.com / password123"
puts "Employee 2: jane.smith@office.com / password123"
