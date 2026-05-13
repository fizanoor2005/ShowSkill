import 'package:flutter/material.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/portfolio_builder_feature/kabeerportfolio.dart';
import 'package:showskill/features/portfolio_builder_feature/main_dashboard_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/portfolio.dart';
import 'package:showskill/features/portfolio_builder_feature/porifolio_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_template_keys.dart';

class PublicPortfolioScreen extends StatelessWidget {
  const PublicPortfolioScreen({
    super.key,
    required this.slug,
  });

  final String slug;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: SupabaseService().fetchPublicPortfolio(slug),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return _buildMessageScaffold(
            title: 'Unable to load portfolio',
            message: snapshot.error.toString(),
          );
        }

        final record = snapshot.data;
        if (record == null) {
          return _buildMessageScaffold(
            title: 'Portfolio not found',
            message: 'This shared portfolio link is invalid or no longer public.',
          );
        }

        final templateKey = (record['template_key'] ?? '').toString();
        final portfolioData = record['portfolio_data'];
        final cvData = _normalizeCvData(portfolioData);

        switch (templateKey) {
          case PortfolioTemplateKeys.fiza:
            return FizaPortfolio(cvData: cvData, publicView: true);
          case PortfolioTemplateKeys.kabeer:
            return KabeerPortfolio(cvData: cvData, publicView: true);
          case PortfolioTemplateKeys.dashboard:
            return MainDashboardScreen(cvData: cvData, publicView: true);
          case PortfolioTemplateKeys.portfolioScreen:
            return PortfolioScreen(cvData: cvData, publicView: true);
          default:
            return _buildMessageScaffold(
              title: 'Unsupported template',
              message: 'This portfolio template is not supported yet.',
            );
        }
      },
    );
  }

  static List<Map<String, dynamic>> _normalizeCvData(dynamic rawData) {
    if (rawData is! List) {
      return <Map<String, dynamic>>[];
    }

    return rawData
        .whereType<Map>()
        .map(
          (item) => item.map(
            (key, value) => MapEntry(key.toString(), value),
          ),
        )
        .toList();
  }

  Widget _buildMessageScaffold({
    required String title,
    required String message,
  }) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
