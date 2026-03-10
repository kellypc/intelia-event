class Registration < ApplicationRecord
  validates :name, presence: true, if: -> { current_step == 1 }
  validates :birthdate, presence: true, if: -> { current_step == 1 }
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }, if: -> { current_step == 1 }

  validates :street, :number, :cep, :city, :state, presence: true, if: -> { current_step == 2 }

  validates :phone, :mobile, presence: true, if: -> { current_step == 3 }
end
