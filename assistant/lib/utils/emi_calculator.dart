class ScheduleRow {
  final int month;
  final double beginning;
  final double emi;
  final double principal;
  final double interest;
  final double ending;
  ScheduleRow({
    required this.month,
    required this.beginning,
    required this.emi,
    required this.principal,
    required this.interest,
    required this.ending,
  });
}

class EmiResult {
  final double emi;
  final double totalInterest;
  final double totalPayment;
  final List<ScheduleRow> schedule;
  EmiResult({
    required this.emi,
    required this.totalInterest,
    required this.totalPayment,
    required this.schedule,
  });
}

class EmiCalculator {
  static EmiResult calculate({required double P, required double annualRatePercent, required int nMonths}) {
    final r = annualRatePercent / 12.0 / 100.0;
    double emi;
    if (r == 0) {
      emi = P / nMonths;
    } else {
      final powFactor = (1 + r).pow(nMonths);
      emi = P * r * powFactor / (powFactor - 1);
    }
    double balance = P;
    final schedule = <ScheduleRow>[];
    double totalInterest = 0;
    for (int m = 1; m <= nMonths; m++) {
      final interest = balance * r;
      final principal = emi - interest;
      final ending = (balance - principal).clamp(0.0, double.infinity);
      schedule.add(ScheduleRow(
        month: m,
        beginning: balance,
        emi: emi,
        principal: principal,
        interest: interest,
        ending: ending,
      ));
      balance = ending;
      totalInterest += interest;
    }
    final totalPayment = P + totalInterest;
    return EmiResult(emi: emi, totalInterest: totalInterest, totalPayment: totalPayment, schedule: schedule);
  }
}

extension on double {
  double pow(int exponent) => mathPow(this, exponent);
}

// small local pow implementation to avoid importing dart:math in many files
double mathPow(double base, int exponent) {
  double res = 1.0;
  for (int i = 0; i < exponent; i++) res *= base;
  return res;
}
