class Child < ApplicationRecord
  belongs_to :group
  has_many :attendances, dependent: :destroy
end
