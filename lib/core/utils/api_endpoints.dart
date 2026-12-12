abstract final class ApiEndpoints {
  static const baseUrl = 'https://mock.notice101.local';
  static const notices = '/notices';
  static const readAll = '/notices/read-all';
  static const filterParam = 'filter';
  static const filterUnread = 'unread';

  static String markRead(String id) => '/notices/$id/read';

  static String markUnread(String id) => '/notices/$id/unread';
}
