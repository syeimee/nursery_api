class Attendance < ApplicationRecord
  belongs_to :child

  enum :status, { 出席: 0, 欠席: 1, 遅刻: 2 }
end
