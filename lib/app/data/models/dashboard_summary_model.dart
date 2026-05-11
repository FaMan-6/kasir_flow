class DashboardSummaryModel {
  final int weeklyIncome;
  final int todayTransactions;
  final int totalProducts;
  final int lastWeekIncome;
  final double percentageIncome;

  DashboardSummaryModel({
    this.weeklyIncome = 0,
    this.todayTransactions = 0,
    this.totalProducts = 0,
    this.lastWeekIncome = 0,
    this.percentageIncome = 0.0,
  });

  factory DashboardSummaryModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return DashboardSummaryModel();
    }

    return DashboardSummaryModel(
      weeklyIncome: (json['weekly_income'] ?? 0) as int,
      todayTransactions: (json['today_transactions'] ?? 0) as int,
      totalProducts: (json['total_products'] ?? 0) as int,
      lastWeekIncome: (json['last_week_income'] ?? 0) as int,
      percentageIncome: (json['income_percentage'] ?? 0).toDouble(),
    );
  }
}
