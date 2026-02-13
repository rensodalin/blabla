import 'package:flutter/material.dart';
import '../../../model/ride_pref/ride_pref.dart';
import '../../../services/rides_service.dart';
import '../../theme/theme.dart';
import '../../widgets/display/bla_divider.dart';

class RidesScreen extends StatelessWidget {
  final RidePref ridePref;
  const RidesScreen({super.key, required this.ridePref});

  @override
  Widget build(BuildContext context) {
    final rides = RidesService.filterBy(
      departure: ridePref.departure,
      arrival: ridePref.arrival,
      seatRequested: ridePref.requestedSeats,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("${ridePref.departure.name} → ${ridePref.arrival.name}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(BlaSpacings.m),
        child: Column(
          children: [ 
            Text(
              "${rides.length} rides available",
              style: BlaTextStyles.body.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: BlaSpacings.m),
            Expanded(
              child: ListView.separated(
                itemCount: rides.length,
                separatorBuilder: (ctx, index) => const BlaDivider(),
                itemBuilder: (ctx, index) {
                  final ride = rides[index];
                  return ListTile(
                    title: Text("${ride.departureLocation.name} → ${ride.arrivalLocation.name}"),
                    subtitle: Text(
                      "${ride.driver.firstName} • ${ride.pricePerSeat}€ • ${ride.remainingSeats} seats left",
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
