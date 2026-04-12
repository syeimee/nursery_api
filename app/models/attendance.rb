class Attendance < ApplicationRecord
  PRESENT = 0
  ABSENT = 1
  LATE = 2
  EARLY = 3
  belongs_to :child

  enum :status, { 出席: PRESENT, 欠席: ABSENT, 遅刻: LATE, 早退: EARLY }

  def self.calculate_summary(type, date)
    case type
    when :total
      Attendance.where(date: date).count
    when :present
      Attendance.where(status: :出席, date: date).count
    when :absent
      Attendance.where(status: :欠席, date: date).count
    when :late
      Attendance.where(status: :遅刻, date: date).count
    when :early
      Attendance.where(status: :早退, date: date).count
    else
      0
    end
  end
end
