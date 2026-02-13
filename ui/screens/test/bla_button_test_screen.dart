import 'package:flutter/material.dart';
import '../../theme/theme.dart';
import '../../widgets/actions/bla_button.dart';

class BlaButtonTestScreen extends StatelessWidget {
  const BlaButtonTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BlaButton Test Screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(BlaSpacings.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Primary Button", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: BlaSpacings.s),
            BlaButton(
              label: "Primary Button",
              onPressed: () => print("Primary pressed"),
              type: BlaButtonType.primary,
            ),
            const SizedBox(height: BlaSpacings.m),
            
            const Text("Primary Button with Icon", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: BlaSpacings.s),
            BlaButton(
              label: "Primary with Icon",
              onPressed: () => print("Primary icon pressed"),
              type: BlaButtonType.primary,
              icon: Icons.search,
            ),
            const SizedBox(height: BlaSpacings.m),

            const Text("Secondary Button", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: BlaSpacings.s),
            BlaButton(
              label: "Secondary Button",
              onPressed: () => print("Secondary pressed"),
              type: BlaButtonType.secondary,
            ),
            const SizedBox(height: BlaSpacings.m),

            const Text("Secondary Button with Icon", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: BlaSpacings.s),
            BlaButton(
              label: "Secondary with Icon",
              onPressed: () => print("Secondary icon pressed"),
              type: BlaButtonType.secondary,
              icon: Icons.calendar_month,
            ),
            const SizedBox(height: BlaSpacings.m),

            const Text("Disabled Button", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: BlaSpacings.s),
            const BlaButton(
              label: "Disabled Button",
              onPressed: null,
              type: BlaButtonType.primary,
            ),
          ],
        ),
      ),
    );
  }
}
