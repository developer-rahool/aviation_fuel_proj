// ignore_for_file: use_build_context_synchronously, must_be_immutable

import 'package:aviation_fuel/controller/mainn_provider.dart';
import 'package:aviation_fuel/view/flight_plaining/flight_plan_list.dart';
import 'package:aviation_fuel/widgets/custom_alert_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

class FlightPlanningScreen extends StatefulWidget {
  const FlightPlanningScreen({super.key});

  @override
  State<FlightPlanningScreen> createState() => _FlightPlanningScreenState();
}

class _FlightPlanningScreenState extends State<FlightPlanningScreen> {
  final storage = const FlutterSecureStorage();
  final TextEditingController distanceController = TextEditingController();
  int altitude = 30000;
  String weather = 'Clear';

  @override
  void dispose() {
    distanceController.dispose();
    super.dispose();
  }

  void _saveFlightPlan() async {
    final distance = distanceController.text;

    if (distance.isEmpty ||
        double.tryParse(distance) == null ||
        double.parse(distance) <= 0) {
      showCupertinoDialog(
        context: context,
        builder:
            (context) => CustomAlert(
              title: "Error",
              content: 'Please enter a valid distance',
            ),
      );
      return;
    }

    await storage.write(key: 'distance', value: distance);
    await storage.write(key: 'altitude', value: altitude.toString());
    await storage.write(key: 'weather', value: weather);

    showCupertinoDialog(
      context: context,
      builder:
          (context) => CustomAlert(
            title: "Success",
            content: 'Flight Plan Saved Successfully!',
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Flight Planning'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                CupertinoButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => const FlightPlanListScreen(),
                      ),
                    );
                  },
                  child: const Text('Flight Planning List'),
                ),
                const SizedBox(height: 30),
                CupertinoTextField(
                  placeholder: 'Distance (in nautical miles)',
                  keyboardType: TextInputType.number,
                  controller: distanceController,
                ),
                const SizedBox(height: 30),
                const Text('Select Altitude:', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 15),
                AltitudeState(
                  initialAltitude: altitude,
                  onChanged: (value) => altitude = value,
                ),
                const SizedBox(height: 30),
                const Text(
                  'Weather Conditions:',
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 15),
                WeatherState(
                  initialWeather: weather,
                  onChanged: (value) => weather = value,
                ),
                const SizedBox(height: 30),
                CupertinoButton.filled(
                  onPressed: _saveFlightPlan,
                  child: const Text('Save Flight Plan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AltitudeState extends StatefulWidget {
  final int initialAltitude;
  final ValueChanged<int> onChanged;

  const AltitudeState({
    super.key,
    required this.initialAltitude,
    required this.onChanged,
  });

  @override
  State<AltitudeState> createState() => _AltitudeStateState();
}

class _AltitudeStateState extends State<AltitudeState> {
  late FixedExtentScrollController scrollController;

  @override
  void initState() {
    super.initState();
    final initialIndex = (widget.initialAltitude ~/ 500) - 1;
    scrollController = FixedExtentScrollController(initialItem: initialIndex);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<MainnProvider>();

    return CupertinoPicker(
      scrollController: scrollController,
      itemExtent: 32.0,
      onSelectedItemChanged: (index) {
        final value = (index + 1) * 500;
        widget.onChanged(value);
        provider.altitudeState(index: index, altitude: value);
      },
      children: List.generate(80, (index) => Text('${(index + 1) * 500} ft')),
    );
  }
}

class WeatherState extends StatefulWidget {
  final String initialWeather;
  final ValueChanged<String> onChanged;

  const WeatherState({
    super.key,
    required this.initialWeather,
    required this.onChanged,
  });

  @override
  State<WeatherState> createState() => _WeatherStateState();
}

class _WeatherStateState extends State<WeatherState> {
  late FixedExtentScrollController scrollController;
  final List<String> conditions = [
    'Clear',
    'Rainy',
    'Stormy',
    'Windy',
    'Snowy',
  ];

  @override
  void initState() {
    super.initState();
    final initialIndex = conditions.indexOf(widget.initialWeather);
    scrollController = FixedExtentScrollController(
      initialItem: initialIndex >= 0 ? initialIndex : 0,
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<MainnProvider>();

    return CupertinoPicker(
      scrollController: scrollController,
      itemExtent: 32.0,
      onSelectedItemChanged: (index) {
        final value = conditions[index];
        widget.onChanged(value);
        provider.weatherState(index: index);
      },
      children: conditions.map((condition) => Text(condition)).toList(),
    );
  }
}
