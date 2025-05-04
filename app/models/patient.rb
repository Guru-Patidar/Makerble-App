class Patient < ApplicationRecord
  belongs_to :user
  belongs_to :doctor, class_name: 'User', foreign_key: 'doctor_id'
  belongs_to :receptionist, class_name: 'User', foreign_key: 'user_id'
end
