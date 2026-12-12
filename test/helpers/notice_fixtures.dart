import 'package:notice_101/features/notices/domain/entities/notice.dart';

final unreadNotice = Notice(
  id: 'n_unread',
  category: .exams,
  titleEn: 'Exam reminder',
  titleBn: 'পরীক্ষার অনুস্মারক',
  bodyEn: 'Model Test 2 starts tomorrow at 10 AM.',
  bodyBn: 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে।',
  publishedAt: DateTime(2026, 12, 12, 16),
  isRead: false,
);

final otherUnreadNotice = Notice(
  id: 'n_other_unread',
  category: .classes,
  titleEn: 'Class rescheduled',
  titleBn: 'ক্লাসের সময় পরিবর্তন',
  bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
  bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
  publishedAt: DateTime(2026, 12, 12, 9, 45),
  isRead: false,
);

final readNotice = Notice(
  id: 'n_read',
  category: .general,
  titleEn: 'Holiday notice',
  titleBn: 'ছুটির বিজ্ঞপ্তি',
  bodyEn: 'Classes will be off on Monday for the national holiday.',
  bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
  publishedAt: DateTime(2026, 12, 12, 8),
  isRead: true,
);
