import 'package:flutter/material.dart';
import 'package:rentify/models/property.dart';
import 'package:rentify/data/mock_properties.dart';

class PropertyProvider extends ChangeNotifier {
  final List<Property> _properties = List.of(mockProperties);

  final Map<String, Set<String>> _favorites = {};

  List<Property> get properties => List.unmodifiable(_properties);

  List<Property> get availableProperties =>
      _properties.where((p) => p.isAvailable).toList();

  bool isFavorite(String userId, String propertyId) {
    return _favorites[userId]?.contains(propertyId) ?? false;
  }

  void toggleFavorite(String userId, String propertyId) {
    final favorites = _favorites.putIfAbsent(userId, () => <String>{});

    if (favorites.contains(propertyId)) {
      favorites.remove(propertyId);
    } else {
      favorites.add(propertyId);
    }

    notifyListeners();
  }

  List<Property> favoriteProperties(String userId) {
    final favorites = _favorites[userId] ?? <String>{};

    return _properties.where((p) => favorites.contains(p.id)).toList();
  }
}
