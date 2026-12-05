class UserSession {
  static String? userRole; // 'pembeli' or 'penjual'
  static String? userEmail;
  static bool isLoggedIn = false;

  static void login({required String role, required String email}) {
    userRole = role;
    userEmail = email;
    isLoggedIn = true;
  }

  static void logout() {
    userRole = null;
    userEmail = null;
    isLoggedIn = false;
  }

  static bool get isPembeli => userRole == 'pembeli';
  static bool get isPenjual => userRole == 'penjual';
}
