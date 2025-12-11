# 🏢 OfficeHub Pro - Enterprise Workforce Management System

> **A comprehensive, modern Ruby on Rails application for complete office management, employee tracking, and HR operations.**

[![Ruby](https://img.shields.io/badge/Ruby-3.1.2+-red.svg)](https://www.ruby-lang.org/)
[![Rails](https://img.shields.io/badge/Rails-7.2.2+-red.svg)](https://rubyonrails.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Latest-blue.svg)](https://www.postgresql.org/)
[![License](https://img.shields.io/badge/License-Proprietary-lightgrey.svg)]()

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Key Features](#-key-features)
- [Technology Stack](#-technology-stack)
- [Installation](#-installation)
- [Default Credentials](#-default-credentials)
- [User Roles & Permissions](#-user-roles--permissions)
- [System Architecture](#-system-architecture)
- [Features Breakdown](#-features-breakdown)
- [Development](#-development)
- [Project Structure](#-project-structure)

---

## 🎯 Overview

**OfficeHub Pro** is a full-featured enterprise workforce management system designed to streamline office operations, employee management, and HR processes. Built with Ruby on Rails, it provides a modern, secure, and scalable solution for managing employees, tracking attendance, processing payroll, and maintaining comprehensive activity logs.

### Why OfficeHub Pro?

- ✅ **Complete Employee Lifecycle Management** - From onboarding to payroll
- ✅ **Real-time Attendance Tracking** - Automated check-in/check-out with status detection
- ✅ **Role-Based Access Control** - Secure multi-level permissions (Admin, HR, Employee)
- ✅ **HR Approval Workflow** - Streamlined approval process for employee updates
- ✅ **Interactive Dashboards** - Visual analytics with Chart.js integration
- ✅ **Admin-Controlled User Management** - Secure user creation and management
- ✅ **Auto-Generated Employee IDs** - Systematic employee identification
- ✅ **Comprehensive Activity Logging** - Track all employee activities

---

## ✨ Key Features

### 👥 Employee Management
- **Auto-Generated Employee IDs** - System automatically assigns unique IDs (EMP001, EMP002, etc.)
- **Complete Profile Management** - Full employee information with department, position, salary tracking
- **Role-Based User Assignment** - Link employees to HR or Employee role users
- **Employee Status Tracking** - Active, Inactive, and Terminated status management
- **Bulk Employee Operations** - Efficient employee management for admins

### ⏰ Attendance System
- **One-Click Check-In/Check-Out** - Quick attendance marking from dashboard
- **Automatic Status Detection** - Smart detection of Present, Late, Absent, Half-Day statuses
- **Working Hours Calculation** - Automatic calculation of daily working hours
- **Monthly Attendance Reports** - Comprehensive attendance history and statistics
- **Real-time Attendance Dashboard** - Live attendance tracking with visual charts

### 💰 Payroll Management
- **Digital Pay Slips** - Complete pay slip management system
- **Salary Breakdown** - Detailed salary components (base, allowances, deductions)
- **Monthly Pay History** - Complete pay slip archive
- **Net Salary Calculation** - Automatic calculation of net pay

### 📊 Analytics & Reporting
- **Interactive Charts** - Visual data representation using Chart.js
- **Admin Dashboard** - Company-wide statistics and insights
- **Employee Dashboard** - Personal statistics and performance metrics
- **Department Analytics** - Department-wise employee distribution
- **Attendance Trends** - 7-day attendance trend analysis

### 🔐 Security & Access Control
- **Admin-Only User Creation** - Secure user account management
- **Role-Based Permissions** - Granular access control
- **HR Approval Workflow** - Sensitive changes require admin approval
- **Secure Authentication** - Devise-based authentication system
- **Profile Protection** - Employees can only edit limited profile fields

### 📝 Activity Management
- **Activity Logging** - Track meetings, tasks, training, and more
- **Activity Categories** - Organized activity types
- **Activity History** - Complete activity timeline
- **Recent Activities Display** - Quick access to latest activities

---

## 🛠 Technology Stack

### Backend
- **Ruby** 3.1.2+
- **Rails** 7.2.2+
- **PostgreSQL** - Relational database
- **Devise** - Authentication and user management
- **BCrypt** - Password encryption

### Frontend
- **ERB Templates** - Server-side rendering
- **Chart.js** - Interactive data visualization
- **Turbo Rails** - SPA-like page acceleration
- **Stimulus** - Modest JavaScript framework
- **Custom CSS** - Modern, responsive design

### Development Tools
- **Puma** - Web server
- **Brakeman** - Security scanner
- **RuboCop** - Code quality
- **Web Console** - Development debugging

---

## 🚀 Installation

### Prerequisites

Ensure you have the following installed:
- Ruby 3.1.2 or higher
- PostgreSQL (latest version)
- Rails 7.2.2 or higher
- Bundler gem

### Step-by-Step Setup

1. **Navigate to the project directory**
   ```bash
   cd office_crm
   ```

2. **Install Ruby dependencies**
   ```bash
   bundle install
   ```

3. **Set up the database**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. **Start the Rails server**
   ```bash
   rails server
   # or
   rails s
   ```

5. **Access the application**
   - Open your browser and navigate to: `http://localhost:3000`
   - Use the default credentials (see below) to log in

---

## 🔑 Default Credentials

After running `rails db:seed`, you can use these credentials to access the system:

### 👨‍💼 Admin User
- **Email:** `admin@office.com`
- **Password:** `password123`
- **Access:** Full system access, user management, employee management, approvals

### 👩‍💼 HR User
- **Email:** `hr@office.com`
- **Password:** `password123`
- **Access:** Employee management, profile updates (with approval workflow)

### 👤 Employee Users
- **Email:** `john.doe@office.com` or `jane.smith@office.com`
- **Password:** `password123`
- **Access:** Personal dashboard, attendance, pay slips, activities, profile (limited)

---

## 👥 User Roles & Permissions

### 🔴 Admin
**Full System Access**
- ✅ Create and manage users
- ✅ Create and manage all employees
- ✅ Direct employee profile updates (no approval needed)
- ✅ Approve/reject HR-proposed employee updates
- ✅ View all attendance records
- ✅ View all activities
- ✅ Access to all analytics and reports
- ✅ System configuration

### 🔵 HR (Human Resources)
**Employee Management Access**
- ✅ View all employees
- ✅ Edit employee profiles (sensitive fields require admin approval)
- ✅ Update non-sensitive employee information directly
- ✅ Propose salary, department, position changes (pending approval)
- ✅ View employee attendance and activities
- ✅ Access HR-specific reports

### ⚪ Employee
**Personal Access**
- ✅ View personal dashboard
- ✅ Check in/check out
- ✅ View own attendance history
- ✅ View own pay slips
- ✅ Create and view own activities
- ✅ Edit limited profile fields (name, email, phone)
- ❌ Cannot modify salary, department, or position

---

## 🏗 System Architecture

### Database Models

| Model | Description | Key Features |
|-------|-------------|--------------|
| **User** | Authentication & authorization | Devise integration, role-based access |
| **Employee** | Employee profiles | Auto-generated IDs, status tracking |
| **Attendance** | Daily attendance records | Check-in/out, status detection, hours calculation |
| **PaySlip** | Monthly salary information | Salary breakdown, net calculation |
| **Activity** | Activity logging | Type categorization, date tracking |
| **EmployeeUpdate** | HR approval workflow | Pending/approved/rejected status tracking |

### Key Relationships

```
User (1) ──< (1) Employee
Employee (1) ──< (*) Attendance
Employee (1) ──< (*) PaySlip
Employee (1) ──< (*) Activity
Employee (1) ──< (*) EmployeeUpdate
```

---

## 📱 Features Breakdown

### Dashboard Features

#### Employee Dashboard
- **Live Date/Time Display** - Real-time clock
- **Quick Actions** - One-click check-in/check-out buttons
- **Today's Status** - Current attendance status
- **Monthly Statistics** - Present, Absent, Late days count
- **Attendance Chart** - 7-day working hours visualization
- **Recent Activities** - Last 5 activities
- **Recent Pay Slips** - Last 3 pay slips

#### Admin Dashboard
- **Company Statistics** - Total employees, active employees
- **Daily Attendance Overview** - Today's check-ins, present, absent counts
- **Attendance Trends Chart** - 7-day attendance visualization
- **Department Distribution** - Employee distribution by department
- **Pending Approvals** - HR-proposed updates awaiting approval
- **Quick Links** - Fast access to all management features

### Attendance System

- **Check-In Process**
  - One-click check-in button
  - Automatic timestamp recording
  - Status detection (Present/Late based on time)
  
- **Check-Out Process**
  - One-click check-out button
  - Automatic working hours calculation
  - Status update (if not already checked in)

- **Attendance Tracking**
  - Daily attendance records
  - Monthly attendance summary
  - Working hours calculation
  - Status history (Present, Absent, Late, Half-Day, Pending)

### Employee Management

- **Employee Creation**
  - Auto-generated employee IDs (EMP001, EMP002, etc.)
  - Link to existing user accounts (HR or Employee role)
  - Complete profile information
  - Department and position assignment
  - Salary configuration

- **Employee Profile**
  - Personal information (name, email, phone)
  - Employment details (department, position, hire date)
  - Salary information
  - Status management
  - Attendance history
  - Activity log

- **HR Approval Workflow**
  - HR can propose changes to sensitive fields
  - Admin reviews and approves/rejects changes
  - Automatic application of approved changes
  - Rejection with reason tracking

### User Management (Admin Only)

- **User Creation**
  - Email and password setup
  - Role assignment (Employee, HR, Admin)
  - Secure password requirements

- **User Management**
  - View all users
  - Edit user information
  - Update passwords
  - Change roles
  - Delete users (with safety checks)

### Profile Management

- **Employee Self-Service**
  - View own profile
  - Edit personal information (name, email, phone)
  - Cannot modify sensitive fields

- **Admin/HR Management**
  - Full profile access
  - Direct updates (Admin)
  - Approval-required updates (HR)

---

## 💻 Development

### Running the Application

```bash
# Start the Rails server
rails server

# Or use the shorthand
rails s
```

### Database Operations

```bash
# Access Rails console
rails console

# Access database console
rails dbconsole

# Run migrations
rails db:migrate

# Rollback last migration
rails db:rollback

# Reset database (WARNING: Deletes all data)
rails db:reset
```

### Testing

```bash
# Run all tests
rails test

# Run specific test file
rails test test/models/employee_test.rb
```

### Code Quality

```bash
# Run Brakeman security scanner
bundle exec brakeman

# Run RuboCop
bundle exec rubocop
```

---

## 📁 Project Structure

```
office_crm/
├── app/
│   ├── controllers/
│   │   ├── admin/
│   │   │   └── users_controller.rb      # Admin user management
│   │   ├── activities_controller.rb     # Activity management
│   │   ├── attendances_controller.rb     # Attendance tracking
│   │   ├── dashboard_controller.rb      # Dashboard logic
│   │   ├── employees_controller.rb      # Employee management
│   │   ├── employee_updates_controller.rb # HR approval workflow
│   │   ├── pay_slips_controller.rb      # Pay slip management
│   │   └── profiles_controller.rb       # Profile management
│   ├── models/
│   │   ├── user.rb                      # User authentication
│   │   ├── employee.rb                  # Employee model
│   │   ├── attendance.rb                # Attendance model
│   │   ├── pay_slip.rb                  # Pay slip model
│   │   ├── activity.rb                  # Activity model
│   │   └── employee_update.rb           # Approval workflow model
│   ├── views/
│   │   ├── admin/
│   │   │   └── users/                   # Admin user management views
│   │   ├── dashboard/                   # Dashboard views
│   │   ├── employees/                   # Employee management views
│   │   ├── attendances/                 # Attendance views
│   │   ├── pay_slips/                   # Pay slip views
│   │   ├── activities/                  # Activity views
│   │   └── profiles/                    # Profile views
│   ├── assets/
│   │   └── stylesheets/
│   │       └── application.css         # Main stylesheet
│   └── helpers/                         # View helpers
├── config/
│   ├── routes.rb                        # Application routes
│   ├── database.yml                     # Database configuration
│   └── application.rb                   # Application configuration
├── db/
│   ├── migrate/                         # Database migrations
│   └── seeds.rb                         # Seed data
├── public/                              # Static files
├── Gemfile                              # Ruby dependencies
└── README.md                            # This file
```

---

## 🔄 Workflow Examples

### Employee Check-In Process
1. Employee logs in to dashboard
2. Clicks "Check In" button
3. System records timestamp
4. Status automatically set to "Present" or "Late"
5. Dashboard updates with current status

### HR Update Approval Process
1. HR edits employee profile (e.g., salary change)
2. System creates `EmployeeUpdate` record with "pending" status
3. Admin receives notification in dashboard
4. Admin reviews pending update
5. Admin approves or rejects
6. If approved, employee profile automatically updates
7. If rejected, HR receives notification

### Employee Profile Update
1. Employee navigates to Profile page
2. Clicks "Edit Profile"
3. Updates allowed fields (name, email, phone)
4. Saves changes
5. Profile immediately updated

---

## 🎨 UI/UX Features

- **Modern, Clean Interface** - Professional design with intuitive navigation
- **Responsive Layout** - Works on desktop and tablet devices
- **Color-Coded Badges** - Visual role and status indicators
- **Interactive Charts** - Data visualization with Chart.js
- **Real-Time Updates** - Live date/time display
- **Quick Actions** - One-click operations from dashboard
- **Alert System** - Success and error notifications
- **Navigation Bar** - Easy access to all features

---

## 🔒 Security Features

- **Password Encryption** - BCrypt hashing
- **Session Management** - Secure session handling
- **Role-Based Access Control** - Granular permissions
- **Admin-Only User Creation** - Prevents unauthorized account creation
- **CSRF Protection** - Built-in Rails CSRF tokens
- **SQL Injection Protection** - ActiveRecord parameterization
- **XSS Protection** - Automatic HTML escaping

---

## 📝 License

This project is proprietary software created for office management purposes. All rights reserved.

---

## 👨‍💻 Development Team

Built with ❤️ using Ruby on Rails

---

## 📞 Support

For issues, questions, or feature requests, please contact your system administrator.

---

**OfficeHub Pro** - *Streamlining Workforce Management, One Click at a Time* 🚀
