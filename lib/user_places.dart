// lib/providers/user_places.dart
import 'package:favorite_places_app/place.dart'; // Corrected import
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class UserPlacesNotifier extends StateNotifier<List<SelectPlaces>> {
  UserPlacesNotifier() : super(const []);

  void addPlace(String title, XFile image, PlaceLocation location) {
    final newPlace = SelectPlaces(
      title: title,
      image: image,
      location: location,
    );
    state = [newPlace, ...state];
  }
}

final userPlacesProvider =
    StateNotifierProvider<UserPlacesNotifier, List<SelectPlaces>>(
      (ref) => UserPlacesNotifier(),
    );
