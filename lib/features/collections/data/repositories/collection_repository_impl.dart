import '../../domain/entities/collection.dart';
import '../../domain/repositories/collection_repository.dart';
import '../models/collection_model.dart';

class CollectionRepositoryImpl implements CollectionRepository {
  @override
  Future<List<Collection>> getCollections() async {
    // Simulating network delay
    await Future.delayed(const Duration(milliseconds: 500));

    return const [
      CollectionModel(
        id: '1',
        title: 'Collection 1',
        imageUrls: [
          'https://picsum.photos/seed/1/300/400',
          'https://picsum.photos/seed/2/300/400',
          'https://picsum.photos/seed/3/300/400',
          'https://picsum.photos/seed/4/300/400',
        ],
      ),
      CollectionModel(
        id: '2',
        title: 'Collection 2',
        imageUrls: [
          'https://picsum.photos/seed/5/300/400',
          'https://picsum.photos/seed/6/300/400',
          'https://picsum.photos/seed/7/300/400',
          'https://picsum.photos/seed/8/300/400',
          'https://picsum.photos/seed/9/300/400',
        ],
      ),
      CollectionModel(
        id: '3',
        title: 'Collection 3',
        imageUrls: [
          'https://picsum.photos/seed/10/300/400',
          'https://picsum.photos/seed/11/300/400',
        ],
      ),
      CollectionModel(
        id: '4',
        title: 'Collection 4',
        imageUrls: [
          'https://picsum.photos/seed/12/300/400',
          'https://picsum.photos/seed/13/300/400',
          'https://picsum.photos/seed/14/300/400',
        ],
      ),
      CollectionModel(
        id: '5',
        title: 'Collection 5',
        imageUrls: [
          'https://picsum.photos/seed/15/300/400',
        ],
      ),
      CollectionModel(
        id: '6',
        title: 'Collection 6',
        imageUrls: [
          'https://picsum.photos/seed/16/300/400',
          'https://picsum.photos/seed/17/300/400',
        ],
      ),
      CollectionModel(
        id: '7',
        title: 'Collection 7',
        imageUrls: [
          'https://picsum.photos/seed/18/300/400',
          'https://picsum.photos/seed/19/300/400',
          'https://picsum.photos/seed/20/300/400',
        ],
      ),
    ];
  }
}
