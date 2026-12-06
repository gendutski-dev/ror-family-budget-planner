class Category < ApplicationRecord
  belongs_to :parent, class_name: "Category", optional: true
  has_many :children, class_name: "Category", foreign_key: :parent_id, dependent: :restrict_with_error
  has_many :budgets, dependent: :restrict_with_error
  has_many :transactions, dependent: :restrict_with_error

  enum :category_type, {
    income:  1,
    expense: 2,
    saving:  3
  }, validate: true

  validates :name, presence: true, length: { maximum: 100 }
  validates :name, uniqueness: { scope: :category_type }
  validates :category_type, presence: true

  validate :parent_category_must_have_same_type
  validate :parent_category_must_not_be_self

  private

    def parent_category_must_have_same_type
      return if parent.nil?
      return if parent.category_type == category_type

      errors.add(:parent, "must have the same category type")
    end

    def parent_category_must_not_be_self
      return if parent_id.blank?
      return unless persisted? && parent_id == id

      errors.add(:parent, "cannot be the category itself")
    end
end
