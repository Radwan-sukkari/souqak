class EndPoints {
  static List<String> baseUrl = [
    // Portfolio copy: the production URL is redacted.
    // Run with: flutter run --dart-define=API_BASE_URL=https://your-host/api/
    const String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.example.com/api/'),
  ];

  static String ad = "ads";
  static String urgentDiscount="home/products";
  static String detail="products/";
  static String filterAndSearch="search";
  static String teacherAndImageClass="school/classes";
  static String getFilters="search/filters";
  static String contactUs="contacts";
  static String competition="activities";
  static String fcmToken="fcm/update";
}
