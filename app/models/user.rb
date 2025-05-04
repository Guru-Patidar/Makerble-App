class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :patients , dependent: :destroy
  validates :role, presence: true
         
  ROLE = ['Receptionist', 'Doctor']

  def receptionist?
    role == 'Receptionist'
  end

  def doctor?
    role == 'Doctor'    
  end

end
