import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'features/collections/data/repositories/collection_repository_impl.dart';
import 'features/collections/domain/repositories/collection_repository.dart';
import 'features/collections/presentation/pages/collections_screen.dart';
import 'features/collections/presentation/providers/collection_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Dependency Injection for Repository
        Provider<CollectionRepository>(
          create: (_) => CollectionRepositoryImpl(),
        ),
        // Provider for State Management
        ChangeNotifierProxyProvider<CollectionRepository, CollectionProvider>(
          create: (context) => CollectionProvider(
            repository: context.read<CollectionRepository>(),
          ),
          update: (context, repository, previous) =>
              CollectionProvider(repository: repository),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Intern Assignment',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const CollectionsScreen(),
      ),
    );
  }
}
