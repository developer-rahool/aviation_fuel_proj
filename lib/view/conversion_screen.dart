import 'package:aviation_fuel/controller/mainn_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class ConversionScreen extends StatefulWidget {
  const ConversionScreen({super.key});

  @override
  State<ConversionScreen> createState() => _ConversionScreenState();
}

class _ConversionScreenState extends State<ConversionScreen> {
  final List<String> units = ['Gallons', 'Liters', 'Pounds', 'Kilograms'];
  TextEditingController inputController = TextEditingController();
  FixedExtentScrollController? fromUnitController;
  FixedExtentScrollController? toUnitController;

  String fromUnit = 'Gallons';
  String toUnit = 'Liters';
  double convertedValue = 0;

  @override
  void initState() {
    super.initState();
    fromUnitController = FixedExtentScrollController(
      initialItem: units.indexOf(fromUnit),
    );
    toUnitController = FixedExtentScrollController(
      initialItem: units.indexOf(toUnit),
    );
  }

  @override
  void dispose() {
    inputController.dispose();
    fromUnitController?.dispose();
    toUnitController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Conversion')),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 130),
              // Input Field
              CupertinoTextField(
                placeholder: 'Enter value',
                keyboardType: TextInputType.number,
                controller: inputController,
              ),
              const SizedBox(height: 20),
              // From Unit Picker
              CupertinoPicker(
                itemExtent: 32.0,
                scrollController: fromUnitController,
                onSelectedItemChanged: (index) {
                  setState(() {
                    fromUnit = units[index];
                  });
                },
                children: units.map((unit) => Text(unit)).toList(),
              ),
              const SizedBox(height: 10),
              // To Unit Picker
              CupertinoPicker(
                itemExtent: 32.0,
                scrollController: toUnitController,
                onSelectedItemChanged: (index) {
                  setState(() {
                    toUnit = units[index];
                  });
                },
                children: units.map((unit) => Text(unit)).toList(),
              ),
              const SizedBox(height: 30),
              // Result Display
              Text('Converted Value:', style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 5),
              Consumer<MainnProvider>(
                builder: (context, provider, _) {
                  return Column(
                    children: [
                      Text(
                        '${convertedValue.toStringAsFixed(2)} ${toUnit == 'Gallons'
                            ? 'gallon'
                            : toUnit == 'Liters'
                            ? 'ltr'
                            : toUnit == 'Pounds'
                            ? 'lbs'
                            : 'kg'}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 30),
                      CupertinoButton.filled(
                        onPressed: () {
                          double inputValue =
                              double.tryParse(inputController.text) ?? 0;
                          setState(() {
                            convertedValue = provider.convertedValue(
                              inputValue: inputValue,
                              fromUnit: fromUnit,
                              toUnit: toUnit,
                              convertedValue: convertedValue,
                            );
                          });
                        },
                        child: const Text('Convert'),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
