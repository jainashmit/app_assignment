import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:faym_assigment/core/theme/app_theme.dart';
import 'package:faym_assigment/features/collections/domain/repositories/collection_repository.dart';
import 'package:faym_assigment/features/collections/presentation/pages/collections_screen.dart';
import 'package:faym_assigment/features/collections/presentation/providers/collection_provider.dart';
import 'package:faym_assigment/features/collections/data/models/collection_model.dart';
import 'package:faym_assigment/features/collections/domain/entities/collection.dart';
// Since we didn't add network_image_mock to dev_dependencies, let's just assume valid urls or handle errors gracefully in test environment?
// Actually simpler: The test environment won't load network images. cached_network_image usually handles this gracefully in tests or we need to mock it.
// For now, let's just test the text presence.

// Mock Repository
class MockCollectionRepository implements CollectionRepository {
  @override
  Future<List<Collection>> getCollections() async {
    return [
      const CollectionModel(id: '1', title: 'Test Collection 1', imageUrls: []),
      const CollectionModel(id: '2', title: 'Test Collection 2', imageUrls: []),
    ];
  }
}

void main() {
  testWidgets('Screen loads and displays collections', (WidgetTester tester) async {
    // Construct the app for testing
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<CollectionRepository>(
            create: (_) => MockCollectionRepository(),
          ),
          ChangeNotifierProxyProvider<CollectionRepository, CollectionProvider>(
            create: (context) => CollectionProvider(
              repository: context.read<CollectionRepository>(),
            ),
            update: (context, repository, previous) =>
                CollectionProvider(repository: repository),
          ),
        ],
        child: MaterialApp(
          home: const CollectionsScreen(),
          theme: AppTheme.lightTheme,
        ),
      ),
    );

    // Initial load might show loader or empty, wait for frame
    await tester.pumpAndSettle();

    // Verify that the title "Collections" is present
    expect(find.text('Collections'), findsOneWidget);
    
    // verify list items are present 
    expect(find.text('Test Collection 1'), findsOneWidget);
    expect(find.text('Test Collection 2'), findsOneWidget);
  });
}
