class ItemGenreModel {
  final int itemId;
  final int genreId;

  ItemGenreModel({
    required this.itemId,
    required this.genreId,
  });

  Map<String, dynamic> toMap() {
    return {
      'item_id': itemId,
      'genre_id': genreId,
    };
  }

  factory ItemGenreModel.fromMap(Map<String, dynamic> map) {
    return ItemGenreModel(
      itemId: map['item_id'],
      genreId: map['genre_id'],
    );
  }

  ItemGenreModel copyWith({
    int? itemId,
    int? genreId,
  }) {
    return ItemGenreModel(
      itemId: itemId ?? this.itemId,
      genreId: genreId ?? this.genreId,
    );
  }
}
