module CurrencyHelper
  def format_currency(amount, **options)
    currency = Rails.application.config.x.currency

    number_to_currency(
      amount,
      unit:      currency.symbol,
      delimiter: currency.delimiter,
      separator: currency.separator,
      format:    "%u%n",
      **options
    )
  end
end
