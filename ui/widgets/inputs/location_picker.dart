import 'package:flutter/material.dart';
import '../../../dummy_data/dummy_data.dart';
import '../../../model/ride/locations.dart';
import '../../theme/theme.dart';

class LocationPicker extends StatefulWidget {
  final String? initTitle;
  const LocationPicker({super.key, this.initTitle});

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  List<Location> filteredLocations = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initially show nothing or common locations. Let's show nothing until typing.
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredLocations = [];
      } else {
        filteredLocations = fakeLocations
            .where((loc) => loc.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _onLocationSelected(Location location) {
    Navigator.of(context).pop(location);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Padding(
              padding: const EdgeInsets.all(BlaSpacings.m),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.arrow_back_ios, color: BlaColors.primary),
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: BlaColors.backgroundAccent,
                        borderRadius: BorderRadius.circular(BlaSpacings.radius),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: widget.initTitle ?? "Search city",
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: BlaSpacings.m,
                            vertical: BlaSpacings.s,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    IconButton(
                      onPressed: () {
                        _searchController.clear();
                        _onSearchChanged("");
                      },
                      icon: const Icon(Icons.close),
                    ),
                ],
              ),
            ),

            // Results List
            Expanded(
              child: ListView.builder(
                itemCount: filteredLocations.length,
                itemBuilder: (ctx, index) {
                  final location = filteredLocations[index];
                  return ListTile(
                    onTap: () => _onLocationSelected(location),
                    title: Text(
                      location.name,
                      style: BlaTextStyles.body.copyWith(
                        color: BlaColors.textNormal,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      location.country.name,
                      style: BlaTextStyles.label.copyWith(
                        color: BlaColors.textLight,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: BlaColors.iconLight,
                    ),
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
