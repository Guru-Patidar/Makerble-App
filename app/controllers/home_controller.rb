class HomeController < ApplicationController

  def index
    @patients = Patient.where(doctor_id: current_user.id)

    if params[:start_date].present? && params[:end_date].present?
      start_date = Date.parse(params[:start_date])
      end_date = Date.parse(params[:end_date])
      @patients = @patients.where(appointment_date: start_date..end_date)
    end

    @patients = @patients.order(appointment_date: :desc).page(params[:page]).per(5)

    filtered_scope = if params[:start_date].present? && params[:end_date].present?
                       @patients.where(appointment_date: start_date..end_date)
                     else
                       @patients
                     end

    @daily_patient_counts = filtered_scope.group(:appointment_date).count

    increment = 0
    @incremental_counts = {}
    filtered_scope.group(:appointment_date).count.sort.each do |date, count|
      increment += count
      @incremental_counts[date] = increment
    end
  end
end
