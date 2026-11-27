class User < ApplicationRecord
  has_secure_password

  has_many :sessions, dependent: :destroy

  before_validation :normalize_email

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true
  validates :password,
    confirmation: true,
    length:       { minimum: 8 },
    format:       {
      with:    /\A(?=.*[a-zA-Z])(?=.*\d)(?=.*[^a-zA-Z0-9\s])\S+\z/,
      message: "must contain letters, numbers, and symbols"
    },
    if:           -> { password.present? }

  private

    def normalize_email
      self.email = email.strip.downcase if email.present?
    end
end
