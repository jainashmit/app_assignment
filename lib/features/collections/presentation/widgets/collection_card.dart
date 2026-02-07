import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/collection.dart';

class CollectionCard extends StatelessWidget {
  final Collection collection;
  final bool isExpanded;
  final VoidCallback onTap;

  const CollectionCard({
    super.key,
    required this.collection,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
        boxShadow: isExpanded
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          _buildContent(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              collection.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            AnimatedRotation(
              turns: isExpanded ? 0.5 : 0, // 180 degrees when expanded
              duration: const Duration(milliseconds: 300),
              child: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return AnimatedCrossFade(
      firstChild: const SizedBox(height: 0, width: double.infinity),
      secondChild: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        child: SizedBox(
          height: 120, // Height for the image row
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: collection.imageUrls.length > 4 ? 4 : collection.imageUrls.length, // Limit to 4 for preview if needed, or show all
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final isLastItem = index == 3 && collection.imageUrls.length > 4;
              
              if (isLastItem) {
                 return _buildMoreImage(collection.imageUrls[index], collection.imageUrls.length - 3);
              }

              return _buildImage(collection.imageUrls[index]);
            },
          ),
        ),
      ),
      crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 300),
       // Using simpler SizeTransition or AnimatedSize logic might be cleaner for height but CrossFade handles content switching well.
       // However, strictly "Accordion" often implies height expansion. AnimatedCrossFade does animate size.
    );
  }

  Widget _buildImage(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          width: 100,
          height: 120,
          color: Colors.grey[300],
        ),
        errorWidget: (context, url, error) => const SizedBox.shrink(),
        imageBuilder: (context, imageProvider) => Container(
          width: 100,
          height: 120,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoreImage(String url, int remainingCount) {
    return Stack(
      children: [
        _buildImage(url),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              '+$remainingCount',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
