class Api::V1::AttendancesController < ApplicationController
  def index
    @attendances = Attendance.all
    render json: @attendances
  end

  def show
    @attendance = Attendance.find(params[:id])
    render json: @attendance
  end

  def create
    @attendance = Attendance.new(attendance_params)
    if @attendance.save
      attendances = Attendance.where(date: @attendance.date)
      NotifyMakeService.new.notify_make(attendances)
      render json: @attendance, status: :created
    else
      render json: @attendance.errors, status: :unprocessable_entity
    end
  end

  def update
    @attendance = Attendance.find(params[:id])
    if @attendance.update(attendance_params)
      attendances = Attendance.where(date: @attendance.date)
      NotifyMakeService.new.notify_make(attendances)
      render json: @attendance
    else
      render json: @attendance.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @attendance = Attendance.find(params[:id])
    @attendance.destroy
    head :no_content
  end

  private

  def attendance_params
    params.require(:attendance).permit(:child_id, :date, :status, :note)
  end
end
