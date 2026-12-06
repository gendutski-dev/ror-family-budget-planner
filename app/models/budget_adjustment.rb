class BudgetAdjustment < ApplicationRecord
  belongs_to :source_budget,
    class_name: "Budget",
    inverse_of: :outgoing_adjustments

  belongs_to :destination_budget,
    class_name: "Budget",
    inverse_of: :incoming_adjustments

  validates :amount, numericality: { greater_than: 0 }
  validates :reason, presence: true

  validate :budgets_must_be_different
  validate :budgets_must_share_month

  private

    def budgets_must_be_different
      return unless source_budget_id && destination_budget_id
      return if source_budget_id != destination_budget_id

      errors.add(:destination_budget, "must differ from source budget")
    end

    def budgets_must_share_month
      return unless source_budget && destination_budget
      return if source_budget.month == destination_budget.month && source_budget.year == destination_budget.year

      errors.add(:destination_budget, "must belong to the same budget month")
    end
end
