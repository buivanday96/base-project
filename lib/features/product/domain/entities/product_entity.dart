/// Entity domain — chỉnh field / fromJson theo contract API thật.
class ProductEntity {
  const ProductEntity({required this.id, required this.title, this.metadata});

  final String id;
  final String title;
  final Map<String, dynamic>? metadata;

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String? ?? json['name'] as String? ?? '',
      metadata: json['metadata'] is Map
          ? Map<String, dynamic>.from(json['metadata'] as Map<dynamic, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      if (metadata != null) 'metadata': metadata,
    };
  }
}
