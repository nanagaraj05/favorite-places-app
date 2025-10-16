// lib/screens/add_place_screen.dart
import 'package:favorite_places_app/place.dart';
import 'package:favorite_places_app/user_places.dart';
import 'package:favorite_places_app/image_input.dart';
// ✅ REMOVED: No longer importing 'location_input.dart'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});
  @override
  ConsumerState<AddPlaceScreen> createState() {
    return _AddPlaceScreenState();
  }
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _titleController = TextEditingController();
  XFile? _selectedImage;
  // ✅ REMOVED: The '_selectedLocation' variable is gone.

  void _savePlace() {
    final enteredTitle = _titleController.text;

    if (enteredTitle.isEmpty || _selectedImage == null) {
      return;
    }

    // ✅ ADDED: Create a default, hardcoded location here.
    // You can change these coordinates and address to whatever you like.
    const hardcodedLocation = PlaceLocation(
      latitude: 37.422,
      longitude: -122.084,
      address: 'Googleplex, Mountain View, CA, USA',
    );

    ref
        .read(userPlacesProvider.notifier)
        .addPlace(
          enteredTitle,
          _selectedImage!,
          hardcodedLocation,
        ); // Use the hardcoded location

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a New Place')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Title'),
              controller: _titleController,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            const SizedBox(height: 16),
            ImageInput(
              onPickImage: (image) {
                _selectedImage = image;
              },
            ),
            // ✅ REMOVED: The LocationInput widget has been completely removed from the UI.
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _savePlace,
              icon: const Icon(Icons.add),
              label: const Text('Add Place'),
            ),
          ],
        ),
      ),
    );
  }
}
