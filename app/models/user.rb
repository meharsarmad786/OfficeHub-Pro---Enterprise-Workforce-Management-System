class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable

  has_one :employee, dependent: :destroy
  enum role: { employee: 0, admin: 1, hr: 2 }
  
  after_initialize :set_default_role, if: :new_record?
  
  private
  
  def set_default_role
    self.role ||= :employee
  end
end
