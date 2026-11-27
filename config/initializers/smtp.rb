smtp = Rails.application.credentials.dig(:smtp)

if smtp.present?
  encryption = smtp[:encryption]&.to_sym

  smtp_settings = {
    address:             smtp[:address],
    port:                smtp[:port],
    domain:              smtp[:domain],
    user_name:           smtp[:username],
    password:            smtp[:password],
    authentication:      smtp[:authentication]&.to_sym || :plain,
    openssl_verify_mode: "peer"
  }

  case encryption
    when :ssl
      smtp_settings[:ssl]             = true
    when :starttls
      smtp_settings[:enable_starttls] = true
    when :none
    # No TLS
    else
      raise ArgumentError, "Unsupported SMTP encryption: #{encryption}"
  end

  Rails.application.config.action_mailer.delivery_method = :smtp
  Rails.application.config.action_mailer.smtp_settings   = smtp_settings
  Rails.application.config.action_mailer.default_options = {
    from: smtp[:sender]
  }
end
