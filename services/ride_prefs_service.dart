// import '../dummy_data/dummy_data.dart';
// import '../model/ride_pref/ride_pref.dart';
// import 'ride_prefs_listener.dart';

// ////
// ///   This service handles:
// ///   - History of the last ride preferences        (to allow users to re-use their last preferences)
// ///   - Curent selected ride preferences.
// ///
// class RidePrefService {
//   ///
//   /// List of past entered ride prefs. LIFO (most recents first)
//   ///
//   static List<RidePref> ridePrefsHistory = fakeRidePrefs; // TODO for now fake data

//   static RidePref? currentRidePref;

//   static bool get hasCurrentRidePref => currentRidePref != null;

//   static List<RidePrefListener> _listeners = [];

//    void addListener(RidePrefListener listener) {
//     _listeners.add(listener);
//   }

//    void setCurrentRidePref(RidePref pref) {
//     currentRidePref = pref;
//     _notifyListeners(pref);
//   }

//    void _notifyListeners(RidePref pref) {
//     for (var listener in _listeners) {
//       listener.onPreferenceSelected(pref);
//     }
//   }

// }

import '../dummy_data/dummy_data.dart';
import '../model/ride_pref/ride_pref.dart';
import '../model/ride/locations.dart';

abstract class RidePrefListener {
  void onPreferenceSelected(RidePref selectedPreference);
}

class RidePrefService {
  RidePref? currentRidePref;

  final List<RidePrefListener> _listeners = [];

  void  addListener(RidePrefListener listener) {
    _listeners.add(listener);
  }

  void setCurrentRidePref(RidePref pref) {
    if(currentRidePref != pref){
          currentRidePref = pref;
      _notifyListeners(pref);
    }
  }

  void _notifyListeners(RidePref pref) {
    for (var listener in _listeners) {
      listener.onPreferenceSelected(pref);
    }
  }
}

class ConsoleLogger implements RidePrefListener {
  @override
  void onPreferenceSelected(RidePref selectedPreference) {
    print(
        "Selected RidePref: ${selectedPreference.departure.name} → ${selectedPreference.arrival.name}, "
        "${selectedPreference.requestedSeats} seats, "
        "Date: ${selectedPreference.departureDate}");
  }
}

void main() {
  final ridePrefService = RidePrefService();
  final logger = ConsoleLogger();

  ridePrefService.addListener(logger);

  final pref1 = RidePref(
    departure: Location(name: 'Paris', country: Country.france),
    departureDate: DateTime.now(),
    arrival: Location(name: 'Lyon', country: Country.france),
    requestedSeats: 2,
  );
  final pref2 = RidePref(
    departure: Location(name: 'Paris', country: Country.france),
    departureDate: DateTime.now(),
    arrival: Location(name: 'Lyon', country: Country.france),
    requestedSeats: 2,
  );

  ridePrefService.setCurrentRidePref(pref1);
  ridePrefService.setCurrentRidePref(pref2);
}
