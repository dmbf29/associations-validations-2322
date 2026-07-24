class Consultation < ActiveRecord::Base
  # associations
  belongs_to :patient # consultation.patient
  belongs_to :doctor # consultation.doctor
  # validations
  validates :occurs_on, presence: true
end
