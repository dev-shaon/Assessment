class NoticeEntity {
  final String id;
  final String category;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final int minutesAgo;
  final bool isRead;
  final String? link;

  const NoticeEntity({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.minutesAgo,
    required this.isRead,
    this.link,
  });

  NoticeEntity copyWith({bool? isRead}) {
    return NoticeEntity(
      id: id,
      category: category,
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      minutesAgo: minutesAgo,
      isRead: isRead ?? this.isRead,
      link: link,
    );
  }
}
