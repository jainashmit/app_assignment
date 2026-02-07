import 'package:equatable/equatable.dart';

class Collection extends Equatable {
  final String id;
  final String title;
  final List<String> imageUrls;

  const Collection({
    required this.id,
    required this.title,
    required this.imageUrls,
  });

  @override
  List<Object?> get props => [id, title, imageUrls];
}
