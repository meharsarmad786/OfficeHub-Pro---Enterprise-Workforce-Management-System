class WelcomeController < ApplicationController
  skip_before_action :authenticate_user!, only: [:index]
  
  def index
    if user_signed_in?
      if current_employee
        redirect_to dashboard_path
      else
        @message = "Your account has been created, but you don't have an employee profile yet. Please contact your administrator to set up your employee profile."
      end
    end
  end
end
