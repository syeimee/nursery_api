require "net/http"
class NotifyMakeService
  def notify_make(attendances)
    date = attendances.first.date
    uri = URI.parse(ENV["MAKE_WEBHOOK_URL"])
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    request = Net::HTTP::Post.new(uri.request_uri)
    request["Content-Type"] = "application/json"
    request.body = {
      event: "attendance_updated",
      date: date,
      records:
        attendances.map do |attendance|
        {
          child_id: attendance.child_id,
          child_name: attendance.child.name,
          class_name: attendance.child.class_name,
          status: attendance.status,
          note: attendance.note
        }
        end,
      summary: {
        total: Attendance.calculate_summary(:total, date),
        present: Attendance.calculate_summary(:present, date),
        absent: Attendance.calculate_summary(:absent, date),
        late: Attendance.calculate_summary(:late, date),
        early: Attendance.calculate_summary(:early, date)
      }
    }.to_json
    http.request(request)
  end
end
