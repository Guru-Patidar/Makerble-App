class PatientsController < ApplicationController

  def index
    @patients = Patient.where(user_id: current_user.id)

    if params[:name].present?
      @patients = @patients.where("patients.name ILIKE ?", "%#{params[:name]}%")
    end

    if params[:gender].present?
      @patients = @patients.where(gender: params[:gender])
    end

    if params[:doctor].present?
      @patients = @patients.joins(:doctor).where("users.email ILIKE ?", "%#{params[:doctor]}%")
    end

    if params[:start_date].present?
      @patients = @patients.where("appointment_date >= ?", params[:start_date])
    end

    if params[:end_date].present?
      @patients = @patients.where("appointment_date <= ?", params[:end_date])
    end

    @patients = @patients.order(appointment_date: :desc).page(params[:page]).per(10)
  end

  def show
    @patient = Patient.find(params[:id])
  end

  def new
    @patient = Patient.new
    @doctors = User.where(role: 'Doctor')
  end

  def create
    @patient = Patient.new(patient_params)

    @patient.user_id = current_user.id

    if @patient.save
      redirect_to patients_path, notice: 'Patient created successfully.'
    else
      render :new
    end
  end

  def edit
    @patient = Patient.find(params[:id])
    @doctors = User.where(role: 'Doctor')
  end

  def update
    @patient = Patient.find(params[:id])

    if @patient.update(patient_params)
      redirect_to patients_path, notice: 'Patient updated successfully.'
    else
      render :edit
    end
  end

  def destroy
    @patient = Patient.find(params[:id])
    @patient.destroy
    redirect_to patients_path, notice: "Patient was successfully deleted."
  end

  private

  def patient_params
    params.require(:patient).permit(:name, :email, :date_of_birth, :gender, :mobile_number, :address, :appointment_date, :notes, :doctor_id)
  end
end
