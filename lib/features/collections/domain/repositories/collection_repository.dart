import '../entities/collection.dart';

abstract class CollectionRepository {
  Future<List<Collection>> getCollections();
}
