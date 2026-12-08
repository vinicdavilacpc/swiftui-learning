func dailyRateFrom(hourlyRate: Int) -> Double {
  var dailyRate: Double = Double(hourlyRate * 8)
  return Double(hourlyRate * 8)
}

func monthlyRateFrom(hourlyRate: Int, withDiscount discount: Double) -> Double {
  var monthlyRate: Double = (Double(hourlyRate * 8 * 22) * (1 - discount/100))
  return monthlyRate.rounded(.up)
}

func workdaysIn(budget: Double, hourlyRate: Int, withDiscount discount: Double) -> Double {
  var workdays: Double = (budget / ((Double(hourlyRate) * (1 - discount/100)) * 8))
  return workdays.rounded(.down)
}

// O valor diário é 8 * valor por hora
// O mês tem 22 dias faturáveis