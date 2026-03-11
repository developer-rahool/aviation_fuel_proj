// ignore_for_file: must_be_immutable

import 'package:aviation_fuel/controller/mainn_provider.dart';
import 'package:aviation_fuel/view/altitude_adjustment_screen.dart';
import 'package:aviation_fuel/view/flight_plaining/flight_planning_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'summary_screen.dart';
import 'conversion_screen.dart';

class FuelCalculationScreen extends StatefulWidget {
  String aircraft;
  String fuelType;

  FuelCalculationScreen({
    super.key,
    required this.aircraft,
    required this.fuelType,
  });

  @override
  State<FuelCalculationScreen> createState() => _FuelCalculationScreenState();
}

class _FuelCalculationScreenState extends State<FuelCalculationScreen> {
  late TextEditingController fuelBurnController;
  late TextEditingController fuelReserveController;

  @override
  void initState() {
    super.initState();
    fuelBurnController = TextEditingController();
    fuelReserveController = TextEditingController();

    context.read<MainnProvider>().setDefaultValues(
      value: widget.aircraft,
      fuelBurnController: fuelBurnController,
      fuelReserveController: fuelReserveController,
    );
  }

  @override
  void dispose() {
    fuelBurnController.dispose();
    fuelReserveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Fuel Calculation'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 80),
                Text(
                  'Aircraft: ${widget.aircraft}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 10),
                Text(
                  'Fuel Type: ${widget.fuelType}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 20),
                CupertinoTextField(
                  placeholder: 'Fuel Burn Rate (per hour)',
                  keyboardType: TextInputType.number,
                  controller: fuelBurnController,
                ),
                const SizedBox(height: 20),
                CupertinoTextField(
                  placeholder: 'Fuel Reserve',
                  keyboardType: TextInputType.number,
                  controller: fuelReserveController,
                ),
                const SizedBox(height: 20),
                CupertinoButton.filled(
                  onPressed: _calculateFuel,
                  child: const Text('Calculate'),
                ),
                const SizedBox(height: 10),
                CupertinoButton(
                  onPressed: _openFlightPlanningScreen,
                  child: const Text('Flight Planning'),
                ),
                CupertinoButton(
                  onPressed: _altitudeAdjustmentScreen,
                  child: const Text('Altitude Adjustment'),
                ),
                CupertinoButton(
                  onPressed: _openConversionScreen,
                  child: const Text('Conversion'),
                ),
                CupertinoButton(
                  onPressed: _showAboutDialog,
                  child: const Text('About APP'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _calculateFuel() {
    final fuelBurn = double.tryParse(fuelBurnController.text);
    final fuelReserve = double.tryParse(fuelReserveController.text);

    if (fuelBurn == null || fuelReserve == null) {
      showCupertinoDialog(
        context: context,
        builder:
            (context) => CupertinoAlertDialog(
              title: const Text('Invalid Input'),
              content: const Text(
                'Please enter valid numbers for fuel values.',
              ),
              actions: [
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
              ],
            ),
      );
      return;
    }

    double totalFuelNeeded = fuelBurn + fuelReserve;

    Navigator.push(
      context,
      CupertinoPageRoute(
        builder:
            (context) => SummaryScreen(
              aircraft: widget.aircraft,
              fuelType: widget.fuelType,
              fuelBurnRate: fuelBurn,
              fuelReserve: fuelReserve,
              totalFuelNeeded: totalFuelNeeded,
            ),
      ),
    );
  }

  void _openConversionScreen() {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => const ConversionScreen()),
    );
  }

  void _openFlightPlanningScreen() {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => const FlightPlanningScreen()),
    );
  }

  void _altitudeAdjustmentScreen() {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (context) => const AltitudeAdjustmentScreen(),
      ),
    );
  }

  void _showAboutDialog() {
    showCupertinoDialog(
      context: context,
      builder:
          (context) => CupertinoAlertDialog(
            title: const Text('About aviation_fuel'),
            content: Column(
              children: const [
                SizedBox(height: 8),
                Text(
                  'Version 1.0.0 ©2025',
                  style: TextStyle(
                    fontSize: 14,
                    color: CupertinoColors.systemGrey,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'This app helps you calculate your Flight Fueling, fuel calculations, optimize your fuel usage, reduce costs with more ease with your own values.',
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
            actions: [
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }
}
