class ActivitiesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_employee, except: [:index, :show]
  before_action :set_activity, only: [:show]

  def index
    if current_user.admin? || current_user.hr?
      # Admin/HR can see all activities
      @activities = Activity.includes(:employee).recent.limit(100)
      @activity_types = Activity.distinct.pluck(:activity_type)
      @is_admin_view = true
    else
      # Regular employees see only their own
      require_employee
      @activities = current_employee.activities.recent.limit(50)
      @activity_types = Activity.distinct.pluck(:activity_type)
      @is_admin_view = false
    end
    
    if params[:type].present?
      @activities = @activities.by_type(params[:type])
    end
  end

  def new
    require_employee
    @activity = current_employee.activities.build
  end

  def create
    require_employee
    @activity = current_employee.activities.build(activity_params)
    @activity.activity_date ||= Time.current

    if @activity.save
      redirect_to @activity, notice: "Activity created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  private

  def set_activity
    if current_user.admin? || current_user.hr?
      @activity = Activity.find(params[:id])
    else
      require_employee
      @activity = current_employee.activities.find(params[:id])
    end
  end

  def activity_params
    params.require(:activity).permit(:activity_type, :description, :activity_date)
  end
end
