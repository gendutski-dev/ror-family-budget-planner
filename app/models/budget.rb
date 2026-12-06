class Budget < ApplicationRecord
  belongs_to :category
  has_many :outgoing_adjustments,
    class_name:  "BudgetAdjustment",
    foreign_key: :source_budget_id,
    inverse_of:  :source_budget,
    dependent:   :restrict_with_error

  has_many :incoming_adjustments,
    class_name:  "BudgetAdjustment",
    foreign_key: :destination_budget_id,
    inverse_of:  :destination_budget,
    dependent:   :restrict_with_error

  MIN_PREVIOUS_PERIOD = (-6.months).freeze
  MAX_NEXT_PERIOD     = (5.years).freeze

  enum :month, {
    january:   1,
    february:  2,
    march:     3,
    april:     4,
    may:       5,
    june:      6,
    july:      7,
    august:    8,
    september: 9,
    october:   10,
    november:  11,
    december:  12
  }, validate: true

  validates :amount, numericality: { greater_than_or_equal_to: 0 }
  validates :category_id, uniqueness: { scope: [ :month, :year ] }
  validate :period_must_be_in_valid_range

  private

    def period_must_be_in_valid_range
      return if year.blank? || month.blank?

      month_int = self.class.months[month]
      return if month_int.nil?

      now      = Time.current
      min_date = (now + MIN_PREVIOUS_PERIOD).beginning_of_month
      max_date = (now + MAX_NEXT_PERIOD).end_of_month

      period = Time.zone.local(year, month_int)
      unless period.between?(min_date, max_date)
        errors.add(:base, "the budget range should be between #{min_date.strftime('%b %Y')} and #{max_date.strftime('%b %Y')}")
      end
    end
end
