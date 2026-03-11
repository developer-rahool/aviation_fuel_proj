import 'package:flutter/cupertino.dart';
import '../view/fuel_calculation_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedAircraft = 'Cessna 172';
  String selectedFuelType = 'Jet A';

  final aircraftOptions = [
    'Cessna 172',
    'Cessna 182',
    'Piper PA-28 Cherokee',
    'Piper PA-34 Seneca',
    'Beechcraft Bonanza',
    'Mooney M20',
    'Diamond DA40',
    'Boeing 737-800',
    'Boeing 737 MAX',
    'Boeing 747-400',
    'Boeing 777-300ER',
    'Boeing 787-9 Dreamliner',
    'Airbus A320',
    'Airbus A321neo',
    'Airbus A350',
    'Embraer E175',
    'Bombardier CRJ900',
    'F-16 Fighting Falcon',
    'F-22 Raptor',
    'F-35 Lightning II',
    'A-10 Thunderbolt II',
    'B-52 Stratofortress',
    'C-130 Hercules',
    'Eurofighter Typhoon',
    'Sukhoi Su-30',
    'Boeing 747-8F',
    'Antonov An-225',
    'Lockheed C-5 Galaxy',
    'Airbus A330-200F',
    'Bell 206',
    'Sikorsky UH-60 Black Hawk',
    'Airbus H125',
    'Robinson R44',
    'Gulfstream G650',
    'Bombardier Global 7500',
    'Dassault Falcon 7X',
    'Cessna Citation X',
  ];

  final fuelOptions = [
    'Jet A',
    'Jet A-1',
    'Jet B',
    'Avgas 100LL',
    'Avgas 82UL',
    'HEFA',
    'FT-SPK',
    'ATJ',
    'JP-4',
    'JP-5',
    'JP-8',
    'Mogas',
    'Diesel',
  ];
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Aviation Fuel Calculator'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CupertinoPicker(
                itemExtent: 32.0,
                scrollController: FixedExtentScrollController(
                  initialItem: aircraftOptions.indexOf(selectedAircraft),
                ),
                onSelectedItemChanged: (int index) {
                  setState(() {
                    selectedAircraft = aircraftOptions[index];
                  });
                },
                children: aircraftOptions.map((e) => Text(e)).toList(),
              ),
              const SizedBox(height: 20),
              CupertinoPicker(
                itemExtent: 32.0,
                scrollController: FixedExtentScrollController(
                  initialItem: fuelOptions.indexOf(selectedFuelType),
                ),
                onSelectedItemChanged: (int index) {
                  setState(() {
                    selectedFuelType = fuelOptions[index];
                  });
                },
                children: fuelOptions.map((e) => Text(e)).toList(),
              ),
              const SizedBox(height: 40),
              CupertinoButton.filled(
                onPressed: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder:
                          (context) => FuelCalculationScreen(
                            aircraft: selectedAircraft,
                            fuelType: selectedFuelType,
                          ),
                    ),
                  );
                },
                child: const Text('Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
