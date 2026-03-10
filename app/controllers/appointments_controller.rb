class AppointmentsController < ApplicationController
    def index
        appointments = Appointment.all
        render json: appointments
    end

    def create
        appointment = Appointment.create(appointment_params)
        render json: appointment
    end

    private

    def appointment_params
        params.permit(:doctor_id, :patient_id, :appointment_date, :status, :hospital_name, :additional_note)
    end
end
