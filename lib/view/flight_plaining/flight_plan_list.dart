import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FlightPlanListScreen extends StatefulWidget {
  const FlightPlanListScreen({super.key});

  @override
  State<FlightPlanListScreen> createState() => _FlightPlanListScreenState();
}

class _FlightPlanListScreenState extends State<FlightPlanListScreen> {
  final storage = const FlutterSecureStorage();
  List<Map<String, dynamic>> flightPlans = [];

  @override
  void initState() {
    super.initState();
    _loadFlightPlans();
  }

  Future<void> _loadFlightPlans() async {
    String? distance = await storage.read(key: 'distance');
    String? altitude = await storage.read(key: 'altitude');
    String? weather = await storage.read(key: 'weather');

    if (distance != null && altitude != null && weather != null) {
      setState(() {
        flightPlans = [
          {
            'distance': distance,
            'altitude': int.parse(altitude),
            'weather': weather,
          },
        ];
      });
    }
  }

  void _deleteFlightPlan(int index) async {
    setState(() {
      flightPlans.removeAt(index);
    });

    // Clear storage
    await storage.delete(key: 'distance');
    await storage.delete(key: 'altitude');
    await storage.delete(key: 'weather');
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Saved Flight Plans'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child:
              flightPlans.isEmpty
                  ? const Center(child: Text('No saved flight plans.'))
                  : ListView.builder(
                    itemCount: flightPlans.length,
                    itemBuilder: (context, index) {
                      final plan = flightPlans[index];
                      return CupertinoListTile(
                        title: Text(
                          'Distance: ${plan['distance']} NM',
                          style: const TextStyle(fontSize: 16),
                        ),
                        subtitle: Text(
                          'Altitude: ${plan['altitude']} ft, Weather: ${plan['weather']}',
                        ),
                        trailing: CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => _deleteFlightPlan(index),
                          child: const Icon(
                            CupertinoIcons.delete,
                            color: CupertinoColors.systemRed,
                          ),
                        ),
                      );
                    },
                  ),
        ),
      ),
    );
  }
}
