import 'package:flutter/cupertino.dart';

class SummaryScreen extends StatelessWidget {
  final String aircraft;
  final String fuelType;
  final double fuelBurnRate;
  final double fuelReserve;
  final double totalFuelNeeded;

  const SummaryScreen({
    super.key,
    required this.aircraft,
    required this.fuelType,
    required this.fuelBurnRate,
    required this.fuelReserve,
    required this.totalFuelNeeded,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Summary')),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSummaryRow('Aircraft', aircraft),
                const SizedBox(height: 20),
                _buildSummaryRow('Fuel Type', fuelType),
                const SizedBox(height: 20),
                _buildSummaryRow(
                  'Fuel Burn Rate (per hour)',
                  fuelBurnRate.toString(),
                ),
                const SizedBox(height: 20),
                _buildSummaryRow('Fuel Reserve', fuelReserve.toString()),
                const SizedBox(height: 20),
                _buildSummaryRow(
                  'Total Fuel Needed',
                  totalFuelNeeded.toString(),
                ),
                const SizedBox(height: 40),
                CupertinoButton.filled(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Text('$label: $value', style: const TextStyle(fontSize: 18));
  }
}
