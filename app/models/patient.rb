class Patient < ActiveRecord::Base
  # associations
  has_many :consultations # patient.consultations
  has_many :doctors, through: :consultations # patient.doctors
  has_many :interns, through: :doctors # patient.interns
  # validations

  def some_method
    # @first_name = '' old way
    self.first_name = '' # new way
  end
end
