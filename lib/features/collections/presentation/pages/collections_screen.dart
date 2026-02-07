import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/collection_provider.dart';
import '../widgets/collection_card.dart';

class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({super.key});

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {
  @override
  void initState() {
    super.initState();
    // Load collections when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CollectionProvider>().loadCollections();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Collections'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Navigator pop or similar action
          },
        ),
      ),
      body: Consumer<CollectionProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.collections.isEmpty) {
            return const Center(child: Text('No collections found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.only(top: 16, bottom: 32),
            itemCount: provider.collections.length,
            itemBuilder: (context, index) {
              final collection = provider.collections[index];
              return CollectionCard(
                collection: collection,
                isExpanded: provider.expandedCollectionId == collection.id,
                onTap: () => provider.toggleCollection(collection.id),
              );
            },
          );
        },
      ),
    );
  }
}
