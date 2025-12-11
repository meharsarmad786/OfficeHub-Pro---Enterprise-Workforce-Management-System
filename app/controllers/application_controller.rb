class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  before_action :authenticate_user!, unless: :devise_controller?
  
  # Make current_employee available to views
  helper_method :current_employee
  
  protected
  
  def current_employee
    @current_employee ||= current_user&.employee if current_user
  end
  
  def require_employee
    unless current_employee
      redirect_to welcome_path, alert: "You need to have an employee profile. Please contact your administrator."
      return false
    end
  end
  
  def after_sign_in_path_for(resource)
    if resource.employee
      dashboard_path
    else
      welcome_path
    end
  end
end
