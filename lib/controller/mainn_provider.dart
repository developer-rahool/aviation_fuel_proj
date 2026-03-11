import 'package:aviation_fuel/widgets/custom_alert_box.dart';
import 'package:flutter/cupertino.dart';

class MainnProvider with ChangeNotifier {
  //Flight Planning

  altitudeState({required int index, required int altitude}) {
    int value = (index + 1) * 500;
    altitude = value;
    notifyListeners();
  }

  weatherState({required int index}) {
    ['Clear', 'Rainy', 'Stormy', 'Windy', 'Snowy'][index];
    notifyListeners();
  }

  //Altitude Adjustment
  TextEditingController pressureController = TextEditingController();
  TextEditingController tempController = TextEditingController();
  double adjustedFuelConsumption = 0;

  altitudeAdjButtomFun(BuildContext context, {required int altitude}) {
    final pressure = double.tryParse(pressureController.text);
    final temperature = double.tryParse(tempController.text);

    if (pressure == null || temperature == null) {
      showCupertinoDialog(
        context: context,
        builder:
            (context) =>
                CustomAlert(title: "Error", content: 'Please enter value'),
      );
      return;
    }
    //
    double baseConsumption = 100.0; // Base fuel consumption
    double altitudeFactor = 1 - (altitude / 100000.0);
    double pressureFactor = pressure / 1013.25;
    double temperatureFactor = 1 + ((temperature - 15.0) / 100.0);

    adjustedFuelConsumption =
        baseConsumption * altitudeFactor * pressureFactor * temperatureFactor;
    notifyListeners();
  }

  //Conversion Screen
  updateToUnit({
    required String toUnit,
    required int index,
    required List<String> units,
  }) {
    toUnit = units[index];
    notifyListeners();
  }

  updateFromTo({
    required String fromUnit,
    required int index,
    required List<String> units,
  }) {
    fromUnit = units[index];
    notifyListeners();
  }

  //
  convertedValue({
    required double inputValue,
    required String fromUnit,
    required String toUnit,
    required double convertedValue,
  }) {
    double result = inputValue;

    switch (fromUnit) {
      case 'Gallons':
        switch (toUnit) {
          case 'Liters':
            result = inputValue * 3.78541;
            break;
          case 'Kilograms':
            result = inputValue * 3.065;
            break;
          case 'Pounds':
            result = inputValue * 6.77;
            break;
        }
        break;
      case 'Liters':
        switch (toUnit) {
          case 'Gallons':
            result = inputValue * 0.264172;
            break;
          case 'Kilograms':
            result = inputValue * 0.819;
            break;
          case 'Pounds':
            result = inputValue * 1.785;
            break;
        }
        break;
      case 'Pounds':
        switch (toUnit) {
          case 'Gallons':
            result = inputValue * 0.1492;
            break;
          case 'Kilograms':
            result = inputValue * 0.45;
            break;
          case 'Liters':
            result = inputValue * 0.56;
            break;
        }
        break;
      case 'Kilograms':
        switch (toUnit) {
          case 'Gallons':
            result = inputValue * 0.326;
            break;
          case 'Pounds':
            result = inputValue * 2.22;
            break;
          case 'Liters':
            result = inputValue * 1.2210;
            break;
        }
        break;
    }
    notifyListeners();
    return convertedValue = result;
  }

  //FuelCalculationScreen

  setDefaultValues({
    required String value,
    required TextEditingController fuelBurnController,
    required TextEditingController fuelReserveController,
  }) {
    double fuelBurnRate = 0;
    double fuelReserve = 0;

    switch (value) {
      // General Aviation
      case 'Cessna 172':
        fuelBurnRate = 8.5;
        fuelReserve = 10.0;
        break;
      case 'Cessna 182':
        fuelBurnRate = 13.0;
        fuelReserve = 15.0;
        break;
      case 'Piper PA-28 Cherokee':
        fuelBurnRate = 10.0;
        fuelReserve = 12.0;
        break;
      case 'Piper PA-34 Seneca':
        fuelBurnRate = 24.0;
        fuelReserve = 30.0;
        break;
      case 'Beechcraft Bonanza':
        fuelBurnRate = 15.0;
        fuelReserve = 20.0;
        break;
      case 'Mooney M20':
        fuelBurnRate = 10.5;
        fuelReserve = 12.5;
        break;
      case 'Diamond DA40':
        fuelBurnRate = 9.5;
        fuelReserve = 11.0;
        break;

      // Commercial Aircraft
      case 'Boeing 737-800':
        fuelBurnRate = 4800.0;
        fuelReserve = 5000.0;
        break;
      case 'Boeing 737 MAX':
        fuelBurnRate = 5000.0;
        fuelReserve = 5200.0;
        break;
      case 'Boeing 747-400':
        fuelBurnRate = 13000.0;
        fuelReserve = 14000.0;
        break;
      case 'Boeing 777-300ER':
        fuelBurnRate = 16000.0;
        fuelReserve = 17000.0;
        break;
      case 'Boeing 787-9 Dreamliner':
        fuelBurnRate = 14000.0;
        fuelReserve = 15000.0;
        break;
      case 'Airbus A320':
        fuelBurnRate = 5000.0;
        fuelReserve = 5500.0;
        break;
      case 'Airbus A321neo':
        fuelBurnRate = 5100.0;
        fuelReserve = 5600.0;
        break;
      case 'Airbus A350':
        fuelBurnRate = 15500.0;
        fuelReserve = 16500.0;
        break;
      case 'Embraer E175':
        fuelBurnRate = 2600.0;
        fuelReserve = 2800.0;
        break;
      case 'Bombardier CRJ900':
        fuelBurnRate = 2500.0;
        fuelReserve = 2700.0;
        break;

      // Military Aircraft
      case 'F-16 Fighting Falcon':
        fuelBurnRate = 8000.0;
        fuelReserve = 8500.0;
        break;
      case 'F-22 Raptor':
        fuelBurnRate = 10000.0;
        fuelReserve = 11000.0;
        break;
      case 'F-35 Lightning II':
        fuelBurnRate = 10500.0;
        fuelReserve = 11500.0;
        break;
      case 'A-10 Thunderbolt II':
        fuelBurnRate = 5000.0;
        fuelReserve = 6000.0;
        break;
      case 'B-52 Stratofortress':
        fuelBurnRate = 12000.0;
        fuelReserve = 13000.0;
        break;
      case 'C-130 Hercules':
        fuelBurnRate = 4000.0;
        fuelReserve = 4500.0;
        break;
      case 'Eurofighter Typhoon':
        fuelBurnRate = 9000.0;
        fuelReserve = 10000.0;
        break;
      case 'Sukhoi Su-30':
        fuelBurnRate = 9500.0;
        fuelReserve = 10500.0;
        break;

      // Cargo Aircraft
      case 'Boeing 747-8F':
        fuelBurnRate = 13000.0;
        fuelReserve = 14000.0;
        break;
      case 'Antonov An-225':
        fuelBurnRate = 20000.0;
        fuelReserve = 22000.0;
        break;
      case 'Lockheed C-5 Galaxy':
        fuelBurnRate = 16000.0;
        fuelReserve = 17000.0;
        break;
      case 'Airbus A330-200F':
        fuelBurnRate = 11000.0;
        fuelReserve = 12000.0;
        break;

      // Helicopters
      case 'Bell 206':
        fuelBurnRate = 35.0;
        fuelReserve = 40.0;
        break;
      case 'Sikorsky UH-60 Black Hawk':
        fuelBurnRate = 500.0;
        fuelReserve = 550.0;
        break;
      case 'Airbus H125':
        fuelBurnRate = 120.0;
        fuelReserve = 140.0;
        break;
      case 'Robinson R44':
        fuelBurnRate = 15.0;
        fuelReserve = 18.0;
        break;

      // Private Jets
      case 'Gulfstream G650':
        fuelBurnRate = 5000.0;
        fuelReserve = 5500.0;
        break;
      case 'Bombardier Global 7500':
        fuelBurnRate = 4500.0;
        fuelReserve = 5000.0;
        break;
      case 'Dassault Falcon 7X':
        fuelBurnRate = 4000.0;
        fuelReserve = 4500.0;
        break;
      case 'Cessna Citation X':
        fuelBurnRate = 3500.0;
        fuelReserve = 4000.0;
        break;

      default:
        fuelBurnRate = 0;
        fuelReserve = 0;
        break;
    }

    fuelBurnController.text = fuelBurnRate.toString();
    fuelReserveController.text = fuelReserve.toString();
  }
}
