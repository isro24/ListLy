class TypeModel {
  final int? id;
  final String name;

  TypeModel({
    this.id,
    required this.name,
  });

  factory TypeModel.fromMap(Map<String, dynamic> map) {
    return TypeModel(
      id: map['id'] as int?,
      name: map['name'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  TypeModel copyWith({
    int? id,
    String? name,
  }) {
    return TypeModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}
