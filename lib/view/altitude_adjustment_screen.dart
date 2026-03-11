// ignore_for_file: must_be_immutable

import 'package:aviation_fuel/controller/mainn_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class AltitudeAdjustmentScreen extends StatefulWidget {
  const AltitudeAdjustmentScreen({super.key});

  @override
  State<AltitudeAdjustmentScreen> createState() =>
      _AltitudeAdjustmentScreenState();
}

class _AltitudeAdjustmentScreenState extends State<AltitudeAdjustmentScreen> {
  late MainnProvider mainnProvider;
  int altitude = 30000;

  @override
  void initState() {
    super.initState();
    mainnProvider = context.read<MainnProvider>();
    // Initialize text controllers if needed
    mainnProvider.pressureController.text = '';
    mainnProvider.tempController.text = '';
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Altitude Adjustment'),
      ),
      child: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                const Text('Select Altitude:', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                CupertinoPicker(
                  itemExtent: 32.0,
                  scrollController: FixedExtentScrollController(
                    initialItem: (altitude ~/ 500) - 1,
                  ),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      altitude = (index + 1) * 500;
                    });
                  },
                  children: List.generate(
                    80,
                    (index) => Text('${(index + 1) * 500} ft'),
                  ),
                ),
                const SizedBox(height: 30),
                CupertinoTextField(
                  placeholder: 'Pressure (hPa)',
                  keyboardType: TextInputType.number,
                  controller: mainnProvider.pressureController,
                ),
                const SizedBox(height: 20),
                CupertinoTextField(
                  placeholder: 'Temperature (°C)',
                  keyboardType: TextInputType.number,
                  controller: mainnProvider.tempController,
                ),
                const SizedBox(height: 30),
                const Text(
                  'Adjusted Fuel Consumption:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Consumer<MainnProvider>(
                  builder: (context, provider, _) {
                    return Column(
                      children: [
                        Text(
                          '${provider.adjustedFuelConsumption.toStringAsFixed(2)} liters/hr',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 30),
                        CupertinoButton.filled(
                          onPressed: () {
                            provider.altitudeAdjButtomFun(
                              context,
                              altitude: altitude,
                            );
                          },
                          child: const Text("Calculate"),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    mainnProvider.pressureController.clear();
    mainnProvider.tempController.clear();
    super.dispose();
  }
}
