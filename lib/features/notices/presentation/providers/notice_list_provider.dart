import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final noticeListProvider = Provider<List<NoticeEntity>>((ref) {
  return const [
    NoticeEntity(
      id: 'n_001',
      category: 'exams',
      titleEn: 'Exam routine published',
      titleBn: 'পরীক্ষার রুটিন প্রকাশিত',
      bodyEn: 'The Model Test 2 routine is now on the notice board.',
      bodyBn: 'মডেল টেস্ট ২-এর রুটিন নোটিশ বোর্ডে দেওয়া হয়েছে।',
      publishedAt: '2026-12-09T00:00:00Z',
      isRead: false,
    ),
    NoticeEntity(
      id: 'n_002',
      category: 'classes',
      titleEn: 'New live class added',
      titleBn: 'নতুন লাইভ ক্লাস যোগ হয়েছে',
      bodyEn: 'A Physics live class has been added on Thursday at 8 PM.',
      bodyBn:
          'বৃহস্পতিবার রাত ৮টায় পদার্থবিজ্ঞানের একটি লাইভ ক্লাস যোগ হয়েছে।',
      publishedAt: '2026-12-08T00:00:00Z',
      isRead: false,
    ),
    NoticeEntity(
      id: 'n_003',
      category: 'general',
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday for the national holiday.',
      bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '2026-12-07T00:00:00Z',
      isRead: true,
    ),
  ];
});
