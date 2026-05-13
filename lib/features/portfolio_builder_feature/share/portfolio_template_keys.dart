class PortfolioTemplateKeys {
  static const String fiza = 'fiza';
  static const String kabeer = 'kabeer';
  static const String dashboard = 'dashboard';
  static const String portfolioScreen = 'portfolio-screen';

  static String labelFor(String templateKey) {
    switch (templateKey) {
      case fiza:
        return 'Fiza Portfolio';
      case kabeer:
        return 'Kabeer Portfolio';
      case dashboard:
        return 'Main Dashboard Portfolio';
      case portfolioScreen:
        return 'Classic Portfolio';
      default:
        return 'Portfolio';
    }
  }
}
