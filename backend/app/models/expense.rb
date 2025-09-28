class Expense < ApplicationRecord
  belongs_to :user
  validates :amount, presence: true
  validates :description, presence: true
  validates :category, presence: true
  validates :date, presence: true
  scope :past_weak, -> { where('date < ?', Date.today) }
end
