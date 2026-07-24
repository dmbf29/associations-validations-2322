class Doctor < ActiveRecord::Base
  # associations
  has_many :interns # creates the method-> doctor.interns
  has_many :consultations # doctor.consultations
  has_many :patients, through: :consultations # doctor.patients
  # validations (protecting our DB)
  # validates :column_name, actual_validation: value
  validates :first_name, presence: true
  validates :last_name, uniqueness: true, presence: true
end

# doctor = Doctor.new
# doctor.first_name = 'whatever'
# doctor.save # does this doctor pass the validations? if so, save it
