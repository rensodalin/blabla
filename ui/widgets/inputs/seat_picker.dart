import 'package:flutter/material.dart';
import '../../theme/theme.dart';

class SeatPicker extends StatefulWidget {
  final int initialSeats;
  const SeatPicker({super.key, this.initialSeats = 1});

  @override
  State<SeatPicker> createState() => _SeatPickerState();
}

class _SeatPickerState extends State<SeatPicker> {
  late int _selectedSeats;

  @override
  void initState() {
    super.initState();
    _selectedSeats = widget.initialSeats;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Number of seats"),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.remove_circle_outline, 
                size: 48, 
                color: _selectedSeats > 1 ? BlaColors.primary : BlaColors.greyLight
              ),
              onPressed: _selectedSeats > 1 
                ? () => setState(() => _selectedSeats--) 
                : null,
            ),
            const SizedBox(width: BlaSpacings.xl),
            Text(
              "$_selectedSeats",
              style: BlaTextStyles.heading.copyWith(fontSize: 48),
            ),
            const SizedBox(width: BlaSpacings.xl),
            IconButton(
              icon: Icon(Icons.add_circle_outline, 
                size: 48, 
                color: _selectedSeats < 8 ? BlaColors.primary : BlaColors.greyLight
              ),
              onPressed: _selectedSeats < 8 
                ? () => setState(() => _selectedSeats++) 
                : null,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(BlaSpacings.m),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: BlaColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(BlaSpacings.radius)),
            padding: const EdgeInsets.symmetric(vertical: BlaSpacings.m),
          ),
          onPressed: () => Navigator.pop(context, _selectedSeats),
          child: const Text("Confirm", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
