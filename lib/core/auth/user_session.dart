class UserSession {
  static String? userRole; // 'pembeli' or 'penjual'
  static String? userEmail;
  static String? uid;
  static bool isLoggedIn = false;

  static void login({required String role, required String email, String? userId}) {
    userRole = role;
    userEmail = email;
    uid = userId;
    isLoggedIn = true;
  }

  static void logout() {
    userRole = null;
    userEmail = null;
    uid = null;
    isLoggedIn = false;
  }

  static bool get isPembeli => userRole == 'pembeli';
  static bool get isPenjual => userRole == 'penjual';
  static bool get isAdmin => userRole == 'admin';
}
