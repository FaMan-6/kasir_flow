class SalesChartModel {
  final DateTime date;
  final int totalSales;

  SalesChartModel({required this.date, required this.totalSales});

  factory SalesChartModel.fromJson(Map<String, dynamic> json) {
    return SalesChartModel(
      date: DateTime.parse(json['income_date']),
      totalSales: json['total_income'],
    );
  }
}
