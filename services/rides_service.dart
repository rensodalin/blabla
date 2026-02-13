import '../dummy_data/dummy_data.dart';
import '../model/ride/locations.dart';
import '../model/ride/ride.dart';

class RidesService {
  static List<Ride> availableRides = fakeRides; // TODO for now fake data

  //
  //  filter the rides starting from given departure location
  //
  //
  //  filter the rides starting from given departure location
  //
  static List<Ride> filterByDeparture(List<Ride> rides, Location departure) {
    return rides.where((ride) => ride.departureLocation == departure).toList();
  }

  //
  //  filter the rides starting for the given requested seat number
  //

  static List<Ride> filterBySeatRequested(
    List<Ride> rides,
    int requestedSeat,
  ) {
     return rides.where((ride) => ride.remainingSeats >= requestedSeat).toList();
  }

  //
  //  filter the rides   with several optional criteria (flexible filter options)
  //
  static List<Ride> filterBy({
    Location? departure,
    Location? arrival,
    int? seatRequested,
  }) {
    List<Ride> result = availableRides;
    if (departure != null) {
      result = filterByDeparture(result, departure);
    }
    if (arrival != null) {
      result = result
          .where((ride) => ride.arrivalLocation == arrival)
          .toList();
    }
    if (seatRequested != null) {
      result = filterBySeatRequested(result, seatRequested);
    }
    return result;
  }
}

