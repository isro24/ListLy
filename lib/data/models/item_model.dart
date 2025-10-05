class ItemModel {
  final int? id;
  final String title;
  final int typeId;
  final String? description;
  final String statusUser;
  final String? statusOriginal;
  final String progressType;
  final int lastProgress;
  final double? rating;
  final String? note;
  final String? image;
  final String? bannerImage;
  final String? releasedDay;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? sourceId;
  final String? source;    
  final bool isSynced; 
  final bool isPinned;

  ItemModel({
    this.id,
    required this.title,
    required this.typeId,
    this.description,
    required this.statusUser,
    this.statusOriginal,
    required this.progressType,
    required this.lastProgress,
    this.rating,
    this.note,
    this.image,
    this.bannerImage,
    this.releasedDay,
    this.createdAt,
    this.updatedAt,
    this.sourceId,
    this.source,
    this.isSynced = false,
    this.isPinned = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type_id': typeId,
      'description': description,
      'statusUser': statusUser,
      'statusOriginal': statusOriginal,
      'progressType': progressType,
      'lastProgress': lastProgress,
      'rating': rating,
      'note': note,
      'image': image,
      'bannerImage': bannerImage,
      'releasedDay': releasedDay,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'sourceId': sourceId,
      'source': source,
      'isSynced': isSynced ? 1 : 0,
      'isPinned': isPinned ? 1 : 0,
    };
  }

  factory ItemModel.fromMap(Map<String, dynamic> map) {
    return ItemModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      typeId: map['type_id'] as int,
      description: map['description'] as String?,
      statusUser: (map['statusUser'] ??  'Unknown') as String,
      statusOriginal: map['statusOriginal'] as String?,
      progressType: map['progressType'] as String,
      lastProgress: map['lastProgress'] as int,
      rating: map['rating'] as double?,
      note: map['note'] as String?,
      image: map['image'] as String?,
      bannerImage: map['bannerImage'] as String?,
      releasedDay: map['releasedDay'] as String?,
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : null,
      updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
      sourceId: map['sourceId'] as String?,
      source: map['source'] as String?,
      isSynced: map['isSynced'] == 1,
      isPinned: map['isPinned'] == 1,
    );
  }

  ItemModel copyWith({
    int? id,
    String? title,
    int? typeId,
    String? description,
    String? statusUser,
    String? statusOriginal,
    String? progressType,
    int? lastProgress,
    double? rating,
    String? note,
    String? image,
    String? bannerImage,
    String? releasedDay,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? sourceId,
    String? source,
    bool? isSynced,
    bool? isPinned
  }) {
    return ItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      typeId: typeId ?? this.typeId,
      description: description ?? this.description,
      statusUser: statusUser ?? this.statusUser,
      statusOriginal: statusOriginal ?? this.statusOriginal,
      progressType: progressType ?? this.progressType,
      lastProgress: lastProgress ?? this.lastProgress,
      rating: rating ?? this.rating,
      note: note ?? this.note,
      image: image ?? this.image,
      bannerImage: bannerImage ?? this.bannerImage,
      releasedDay: releasedDay ?? this.releasedDay,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      sourceId: sourceId ?? this.sourceId,
      source: source ?? this.source,
      isSynced: isSynced ?? this.isSynced,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}
