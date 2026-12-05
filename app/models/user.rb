class User < ApplicationRecord
  PASSWORD_RESET_EXPIRATION = 15.minutes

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


  generates_token_for :password_reset, expires_in: PASSWORD_RESET_EXPIRATION do
    # The goal is to ensure the password reset token becomes invalid when the password changes,
    # by taking the last 10 characters of the salt.
    password_salt&.last(10)
  end

  private

    def normalize_email
      self.email = email.strip.downcase if email.present?
    end
end
