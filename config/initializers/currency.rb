currency_config = Rails.application.config.x.currency

currency_config.symbol    = Rails.application.credentials.dig(:app, :currency, :symbol) || "Rp. "
currency_config.delimiter = Rails.application.credentials.dig(:app, :currency, :delimiter) || "."
currency_config.separator = Rails.application.credentials.dig(:app, :currency, :comma_separator) || ","
