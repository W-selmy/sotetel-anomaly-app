class AppConfig {
  AppConfig._();

  //==================================================
  // Application Information
  //==================================================

  static const String appName = 'Smart Anomaly Manager';

  static const String companyName = 'Projet de stage';

  static const String version = '1.0.0';

  static const String buildNumber = '1';

  static const String author = 'Wael Selmi';

  //==================================================
  // Environment
  //==================================================

  static const bool isDebug = true;

  static const bool enableLogs = true;

  static const bool enableRuleEngine = true;

  static const bool enableExport = true;

  static const bool enableLocation = true;

  static const bool enableCamera = true;

  //==================================================
  // Database
  //==================================================

  static const String databaseName = 'smart_anomaly_manager.db';

  static const int databaseVersion = 1;
}
