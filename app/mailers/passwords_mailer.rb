class PasswordsMailer < ApplicationMailer
  def reset(user)
    @user                      = user
    @password_reset_expiration = User::PASSWORD_RESET_EXPIRATION
    mail subject: "Reset your password", to: user.email
  end
end
