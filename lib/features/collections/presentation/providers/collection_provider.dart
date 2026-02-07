import 'package:flutter/foundation.dart';

import '../../domain/entities/collection.dart';
import '../../domain/repositories/collection_repository.dart';

class CollectionProvider extends ChangeNotifier {
  final CollectionRepository repository;

  CollectionProvider({
    required this.repository,
  });

  List<Collection> _collections = [];
  List<Collection> get collections => _collections;

  String? _expandedCollectionId;
  String? get expandedCollectionId => _expandedCollectionId;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadCollections() async {
    _isLoading = true;
    notifyListeners();

    try {
      _collections = await repository.getCollections();
      // Default to expand the first one if available
      if (_collections.isNotEmpty && _expandedCollectionId == null) {
        _expandedCollectionId = _collections.first.id;
      }
    } catch (e) {
      // Handle error accordingly
      if (kDebugMode) {
        print("Error loading collections: $e");
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleCollection(String id) {
    if (_expandedCollectionId == id) {
      _expandedCollectionId = null; // Collapse if already expanded
    } else {
      _expandedCollectionId = id; // Expand the new one
    }
    notifyListeners();
  }
}
