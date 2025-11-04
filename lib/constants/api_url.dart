class ApiUrl {
  static const String baseUrl = "https://api.spendlyapp.com/v1";

  // Authentication
  static const String login = "/auth/login";
  static const String signup = "/auth/signup";
  static const String forgotPassword = "/auth/forgot-password";

  // MPIN
  static const String setMpin = "/auth/set-mpin";
  static const String changeMpin = "/auth/change-mpin";

  // Expenses
  static const String getExpenses = "/expenses";
  static const String addExpense = "/expenses/add";
  static const String updateExpense = "/expenses/update";
  static const String deleteExpense = "/expenses/delete";

  // Budget
  static const String getBudget = "/budget";
  static const String setBudget = "/budget/set";

  // Reports
  static const String reports = "/reports";

  // Profile
  static const String getProfile = "/profile";
  static const String updateProfile = "/profile/update";

  // Backup & Restore
  static const String backup = "/backup";
  static const String restore = "/restore";

  // Notifications (optional)
  static const String notifications = "/notifications";
}
