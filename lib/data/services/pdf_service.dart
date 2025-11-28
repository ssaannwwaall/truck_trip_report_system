import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:get/get.dart';
import '../models/trip_model.dart';
import '../models/user_profile_model.dart';
import '../../core/utils/date_helper.dart';

class PDFService extends GetxService {
  Future<void> generateTripPDF(TripModel trip, UserProfile profile) async {
    final pdf = pw.Document();

    // Calculate values
    final driverPay = trip.totalRate * (profile.driverSalaryPercent / 100);
    final factoringFee = trip.totalRate * (profile.factoringPercent / 100);
    final totalExpenses = trip.fuelExpense + trip.otherExpenses;
    final netProfit = trip.totalRate - totalExpenses - driverPay - factoringFee;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Container(
                padding: const pw.EdgeInsets.all(20),
                color: PdfColors.blue,
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'TRIP REPORT',
                          style: pw.TextStyle(
                            fontSize: 24,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.white,
                          ),
                        ),
                        pw.SizedBox(height: 8),
                        pw.Text(
                          'Load #${trip.loadNumber}',
                          style: const pw.TextStyle(
                            fontSize: 16,
                            color: PdfColors.white,
                          ),
                        ),
                      ],
                    ),
                    pw.Text(
                      DateHelper.formatDate(DateTime.now()),
                      style: const pw.TextStyle(
                        fontSize: 12,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 30),

              // Trip Information
              pw.Text(
                'TRIP INFORMATION',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                padding: const pw.EdgeInsets.all(15),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300),
                  borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
                ),
                child: pw.Column(
                  children: [
                    _buildInfoRow('Broker', trip.brokerName),
                    _buildInfoRow('Date', DateHelper.formatDate(trip.date)),
                    _buildInfoRow('Pickup', trip.pickup),
                    _buildInfoRow('Dropoff', trip.dropoff),
                  ],
                ),
              ),
              pw.SizedBox(height: 30),

              // Financial Breakdown
              pw.Text(
                'FINANCIAL BREAKDOWN',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 10),

              // Revenue
              _buildAmountCard(
                'Total Revenue',
                trip.totalRate,
                PdfColors.blue,
              ),
              pw.SizedBox(height: 10),

              // Expenses
              pw.Container(
                padding: const pw.EdgeInsets.all(15),
                decoration: pw.BoxDecoration(
                  color: PdfColors.red50,
                  border: pw.Border.all(color: PdfColors.red100),
                  borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
                ),
                child: pw.Column(
                  children: [
                    pw.Text(
                      'EXPENSES',
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.red900,
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    _buildAmountRow('Fuel', trip.fuelExpense),
                    _buildAmountRow('Other Expenses', trip.otherExpenses),
                    _buildAmountRow(
                      'Driver Pay (${profile.driverSalaryPercent}%)',
                      driverPay,
                    ),
                    _buildAmountRow(
                      'Factoring Fee (${profile.factoringPercent}%)',
                      factoringFee,
                    ),
                    pw.Divider(color: PdfColors.red200),
                    _buildAmountRow(
                      'Total Expenses',
                      totalExpenses + driverPay + factoringFee,
                      bold: true,
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),

              // Net Profit
              pw.Container(
                padding: const pw.EdgeInsets.all(20),
                decoration: pw.BoxDecoration(
                  color: netProfit >= 0 ? PdfColors.green : PdfColors.red,
                  borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'NET PROFIT',
                      style: pw.TextStyle(
                        fontSize: 18,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.Text(
                      DateHelper.formatCurrency(netProfit),
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                ),
              ),

              pw.Spacer(),

              // Footer
              pw.Divider(),
              pw.Text(
                'Generated by Truck Trip Manager',
                style: const pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey,
                ),
              ),
            ],
          );
        },
      ),
    );

    // Print or share PDF
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  Future<void> generateBulkPDF(
      List<TripModel> trips,
      UserProfile profile,
      DateTime startDate,
      DateTime endDate,
      ) async {
    final pdf = pw.Document();

    // Calculate totals
    double totalRevenue = 0;
    double totalExpenses = 0;
    double totalDriverPay = 0;
    double totalFactoring = 0;
    double totalProfit = 0;

    for (var trip in trips) {
      final driverPay = trip.totalRate * (profile.driverSalaryPercent / 100);
      final factoringFee = trip.totalRate * (profile.factoringPercent / 100);
      final netProfit = trip.totalRate - trip.totalExpenses - driverPay - factoringFee;

      totalRevenue += trip.totalRate;
      totalExpenses += trip.totalExpenses;
      totalDriverPay += driverPay;
      totalFactoring += factoringFee;
      totalProfit += netProfit;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return [
            // Header
            pw.Container(
              padding: const pw.EdgeInsets.all(20),
              color: PdfColors.blue,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'TRIP SUMMARY REPORT',
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 8),
                  pw.Text(
                    '${DateHelper.formatDate(startDate)} - ${DateHelper.formatDate(endDate)}',
                    style: const pw.TextStyle(
                      fontSize: 14,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.Text(
                    'Total Trips: ${trips.length}',
                    style: const pw.TextStyle(
                      fontSize: 14,
                      color: PdfColors.white,
                    ),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 30),

            // Summary Cards
            pw.Row(
              children: [
                pw.Expanded(
                  child: _buildSummaryCard('Revenue', totalRevenue, PdfColors.blue),
                ),
                pw.SizedBox(width: 10),
                pw.Expanded(
                  child: _buildSummaryCard('Expenses', totalExpenses, PdfColors.red),
                ),
                pw.SizedBox(width: 10),
                pw.Expanded(
                  child: _buildSummaryCard('Profit', totalProfit, PdfColors.green),
                ),
              ],
            ),
            pw.SizedBox(height: 30),

            // Trip Table
            pw.Text(
              'DETAILED BREAKDOWN',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Table.fromTextArray(
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: const pw.BoxDecoration(
                color: PdfColors.blue,
              ),
              cellAlignment: pw.Alignment.centerLeft,
              headers: [
                'Load #',
                'Date',
                'Route',
                'Rate',
                'Expenses',
                'Profit',
              ],
              data: trips.map((trip) {
                final driverPay = trip.totalRate * (profile.driverSalaryPercent / 100);
                final factoringFee = trip.totalRate * (profile.factoringPercent / 100);
                final netProfit = trip.totalRate - trip.totalExpenses - driverPay - factoringFee;

                return [
                  trip.loadNumber,
                  DateHelper.formatDate(trip.date),
                  '${trip.pickup} → ${trip.dropoff}',
                  DateHelper.formatCurrency(trip.totalRate),
                  DateHelper.formatCurrency(trip.totalExpenses),
                  DateHelper.formatCurrency(netProfit),
                ];
              }).toList(),
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  // Helper methods for PDF building
  static pw.Widget _buildInfoRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 5),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: const pw.TextStyle(color: PdfColors.grey700)),
          pw.Text(
            value,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildAmountRow(String label, double amount, {bool bold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 5),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            DateHelper.formatCurrency(amount),
            style: pw.TextStyle(
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildAmountCard(String label, double amount, PdfColor color) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: color.shade(0.1),
        border: pw.Border.all(color: color),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: color,
            ),
          ),
          pw.Text(
            DateHelper.formatCurrency(amount),
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildSummaryCard(String label, double amount, PdfColor color) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: color,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
      ),
      child: pw.Column(
        children: [
          pw.Text(
            label,
            style: const pw.TextStyle(
              fontSize: 12,
              color: PdfColors.white,
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            DateHelper.formatCurrency(amount),
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
          ),
        ],
      ),
    );
  }
}