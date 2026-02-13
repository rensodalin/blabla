import 'package:flutter/material.dart';
import '../../../../model/ride/locations.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import '../../../../utils/animations_util.dart';
import '../../../theme/theme.dart';
import '../../../widgets/actions/bla_button.dart';
import '../../../widgets/display/bla_divider.dart';
import '../../rides/rides_screen.dart';
import '../widgets/ride_pref_history_tile.dart';
import 'package:intl/intl.dart';
import '../../../widgets/inputs/location_picker.dart';
import '../../../widgets/inputs/seat_picker.dart';

///
/// A Ride Preference From is a view to select:
///   - A departure location
///   - An arrival location
///   - A date
///   - A number of seats
///
/// The form can be created with an existing RidePref (optional).
///
class RidePrefForm extends StatefulWidget {
  // The form can be created with an optional initial RidePref.
  //use when user select the previous search from history
  final RidePref? initRidePref;

  const RidePrefForm({super.key, this.initRidePref});

  @override
  State<RidePrefForm> createState() => _RidePrefFormState();
}

class _RidePrefFormState extends State<RidePrefForm> {
  Location? departure;
  late DateTime departureDate;
  Location? arrival;
  late int requestedSeats;

  // ----------------------------------
  // Initialize the Form attributes
  // ----------------------------------

  @override
  void initState() {
    super.initState();
    // it mean that when the screen open it set today as today date and start with 1 seat 
    //TODO
    if (widget.initRidePref != null) {
      // start with the same value as user had last time 
      departure = widget.initRidePref!.departure;
      arrival = widget.initRidePref!.arrival;
      departureDate = widget.initRidePref!.departureDate;
      requestedSeats = widget.initRidePref!.requestedSeats;
    } else {
      departureDate = DateTime.now();
      requestedSeats = 1;
    }
  }

  // ----------------------------------
  // Handle events
  // ----------------------------------
  void _switchLocations() {
    setState(() {
      final temp = departure;
      departure = arrival;
      arrival = temp;
    });
  }

  void _handleDepartureTap() async {
    final result = await Navigator.push<Location>(
      context,
      AnimationUtils.createBottomToTopRoute(const LocationPicker(initTitle: "Leaving from")),
    );
    if (result != null) {
      setState(() => departure = result);
    }
  }

  void _handleArrivalTap() async {
    final result = await Navigator.push<Location>(
      context,
      AnimationUtils.createBottomToTopRoute(const LocationPicker(initTitle: "Going to")),
    );
    if (result != null) {
      setState(() => arrival = result);
    }
  }

  void _handleDateTap() async {
    final result = await showDatePicker(
      context: context,
      initialDate: departureDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (result != null) {
      setState(() => departureDate = result);
    }
  }

  void _handleSeatsTap() async {
    final result = await Navigator.push<int>(
      context,
      MaterialPageRoute(builder: (ctx) => SeatPicker(initialSeats: requestedSeats)),
    );
    if (result != null) {
      setState(() => requestedSeats = result);
    }
  }

  void _onSearch() {
    if (departure != null && arrival != null) {
      final ridePref = RidePref(
        departure: departure!,
        arrival: arrival!,
        departureDate: departureDate,
        requestedSeats: requestedSeats,
      );
      
      // navigate to ridescreen
      Navigator.of(context).push(
        MaterialPageRoute(builder: (ctx) => RidesScreen(ridePref: ridePref)),
      );
    }
  }

  // ----------------------------------
  // Compute the widgets rendering
  // ----------------------------------
  bool get _isValid => departure != null && arrival != null;

  // ----------------------------------
  // Build the widgets
  // ----------------------------------
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // handle depart and arrival
        Stack(
          alignment: Alignment.centerRight,
          children: [
            Column(
              children: [
                _RidePrefInput(
                  icon: Icons.radio_button_checked,
                  label: departure?.name ?? "Leaving from",
                  onTap: _handleDepartureTap,
                  isPlaceHolder: departure == null,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: BlaSpacings.m),
                  child: BlaDivider(),
                ),
                _RidePrefInput(
                  icon: Icons.radio_button_checked,
                  label: arrival?.name ?? "Going to",
                  onTap: _handleArrivalTap,
                  isPlaceHolder: arrival == null,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: BlaSpacings.m),
              child: IconButton(
                onPressed: _switchLocations,
                icon: Icon(Icons.swap_vert, color: BlaColors.primary),
              ),
            ),
          ],
        ),
        const BlaDivider(),
        // Date
        _RidePrefInput(
          icon: Icons.calendar_month_outlined,
          label: DateFormat('EEE d MMM').format(departureDate),
          onTap: _handleDateTap,
        ),
        const BlaDivider(),
        // Seats
        _RidePrefInput(
          icon: Icons.person_outline,
          label: "$requestedSeats",
          onTap: _handleSeatsTap,
        ),
        const SizedBox(height: BlaSpacings.m),
        // Search Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: BlaSpacings.m),
          child: BlaButton(
            label: "Search",
            onPressed: _isValid ? _onSearch : null,
            type: BlaButtonType.primary,
          ),
        ),
      ],
    );
  }
}


//custom widget for one line 
//can be tap to open picker 
//show placeholde if nothung select \erf 
class _RidePrefInput extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPlaceHolder; // true if text is just a placeholder

  const _RidePrefInput({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isPlaceHolder = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(BlaSpacings.m),
        child: Row(
          children: [
            Icon(icon, color: BlaColors.iconLight, size: 24),
            const SizedBox(width: BlaSpacings.m),
            Expanded(
              child: Text(
                label,
                style: BlaTextStyles.body.copyWith(
                  color: isPlaceHolder ? BlaColors.textLight : BlaColors.textNormal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
