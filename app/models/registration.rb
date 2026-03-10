class Registration < ApplicationRecord
  validates :name, :birthdate, :email,
            presence: true,
            if: :step1?

  validates :street, :number, :cep, :city, :state,
            presence: true,
            if: :step2?

  validates :phone, :mobile,
            presence: true,
            if: :step3?

  private

  def step1?
    current_step == 1
  end

  def step2?
    current_step == 2
  end

  def step3?
    current_step == 3
  end
end
