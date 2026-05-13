import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:showskill/core/models/fizaeducation_provider.dart';
import 'package:showskill/core/models/fizaexperience_provider.dart';
import 'package:showskill/core/models/fizaskill_provider.dart';
import 'package:showskill/core/models/fizawork_provider.dart';
import 'package:showskill/core/models/homescreen_provider.dart';
import 'package:showskill/core/models/kabeereducation_provider.dart';
import 'package:showskill/core/models/kabeerexperience_provider.dart';
import 'package:showskill/core/models/kabeerprtfolio_provider.dart';
import 'package:showskill/core/models/kabeerskillsprovider_.dart';
import 'package:showskill/core/models/kabeerworkprovider.dart';
import 'package:showskill/core/models/portfolio_provider.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/auth/repository/auth_repository.dart';

class AppProviders {
  static List<SingleChildWidget> build() {
    return [
      Provider<SupabaseService>(create: (_) => SupabaseService()),
      Provider<AuthRepository>(
        create: (context) => AuthRepository(context.read<SupabaseService>()),
      ),
      ChangeNotifierProvider(create: (_) => FizaPortfolioProvider()),
      ChangeNotifierProvider(create: (_) => FizaSkillsProvider()),
      ChangeNotifierProvider(create: (_) => FizaEducationProvider()),
      ChangeNotifierProvider(create: (_) => FizaExperienceProvider()),
      ChangeNotifierProvider(create: (_) => FizaProjectsProvider()),
      ChangeNotifierProvider(create: (_) => KabeerPortfolioProvider()),
      ChangeNotifierProvider(create: (_) => KabeerSkillsProvider()),
      ChangeNotifierProvider(create: (_) => KabeerEducationProvider()),
      ChangeNotifierProvider(create: (_) => KabeerProjectsProvider()),
      ChangeNotifierProvider(create: (_) => KabeerExperienceProvider()),
      ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
    ];
  }
}
