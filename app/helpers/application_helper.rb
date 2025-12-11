module ApplicationHelper
  def format_currency(amount)
    number_with_precision(amount, precision: 2, delimiter: ',')
  end
end
