class RegistrationsController < ApplicationController
  before_action :set_registration, only: [ :step1, :step2, :step3, :update ]

  def new
    registration = Registration.new(current_step: 1)
    registration.save(validate: false)

    redirect_to step1_registration_path(registration.id)
  end

  def step1
  end

  def step2
  end

  def step3
  end

  def update
    if @registration.update(registration_params)
      flash[:notice] = "Dados salvos com sucesso!"

      case @registration.current_step
      when 1
        @registration.update(current_step: 2)
        redirect_to step2_registration_path(@registration)
      when 2
        @registration.update(current_step: 3)
        redirect_to step3_registration_path(@registration)
      else
        redirect_to root_path, notice: "Cadastro concluído!"
      end
    else
      render "step#{@registration.current_step}"
    end
  end

  private

  def set_registration
    @registration = Registration.find(params[:id])
  end

  def registration_params
    params.require(:registration).permit(
      :current_step,
      :name,
      :birthdate,
      :email,
      :street,
      :number,
      :cep,
      :city,
      :state,
      :phone,
      :mobile
    )
  end
end
