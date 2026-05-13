import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/models/fizaeducation_provider.dart';
import 'package:showskill/core/models/fizaexperience_provider.dart';
import 'package:showskill/core/models/fizaskill_provider.dart';
import 'package:showskill/core/models/fizawork_provider.dart';
import 'package:showskill/core/models/kabeereducation_provider.dart';
import 'package:showskill/core/models/kabeerexperience_provider.dart';
import 'package:showskill/core/models/kabeerprtfolio_provider.dart';
import 'package:showskill/core/models/kabeerskillsprovider_.dart';
import 'package:showskill/core/models/kabeerworkprovider.dart';
import 'package:showskill/core/models/portfolio_provider.dart';

class PortfolioShareSnapshot {
  static List<Map<String, dynamic>> buildFizaSnapshot(
    BuildContext context,
    List<Map<String, dynamic>> baseCvData, {
    String? profileImage1Override,
    String? profileImage2Override,
    String? resumeUrlOverride,
    String? githubUrlOverride,
    String? linkedinUrlOverride,
  }) {
    final snapshot = _cloneCvData(baseCvData);
    final first = _ensureFirst(snapshot);
    final common = _ensureMap(first, 'common');
    final aboutSection = _ensureMap(first, 'about_section');
    final aboutContact = _ensureMap(aboutSection, 'contact');

    final provider = context.read<FizaPortfolioProvider>();
    final skillsProvider = context.read<FizaSkillsProvider>();
    final educationProvider = context.read<FizaEducationProvider>();
    final projectsProvider = context.read<FizaProjectsProvider>();
    final experienceProvider = context.read<FizaExperienceProvider>();

    try {
      // Debug: log provider list lengths to help diagnose missing data
      // Use debugPrint to avoid truncation in Flutter logs
      debugPrint(
        'buildFizaSnapshot - skills: ${skillsProvider.skillsList.length}',
      );
      debugPrint(
        'buildFizaSnapshot - education: ${educationProvider.educationList.length}',
      );
      debugPrint(
        'buildFizaSnapshot - projects: ${projectsProvider.projectsList.length}',
      );
      debugPrint(
        'buildFizaSnapshot - experience: ${experienceProvider.experienceList.length}',
      );
    } catch (_) {}

    common['name'] = provider.name ?? common['name'];
    common['appbarname'] = provider.appBarName ?? common['appbarname'];
    common['profession'] = provider.profession ?? common['profession'];
    common['greeting'] = provider.greetingText ?? common['greeting'];
    common['email'] = provider.email ?? common['email'];
    common['location'] = provider.location ?? common['location'];
    common['phone'] = provider.phone ?? common['phone'];

    aboutSection['description'] =
        provider.abouttext ?? aboutSection['description'];
    // merge provider social links if present
    if (provider.githubUrl != null && provider.githubUrl!.trim().isNotEmpty) {
      final socialLinks = _ensureSocialLinks(common);
      _upsertSocialLink(
        socialLinks,
        platformLabel: 'GitHub',
        url: provider.githubUrl!.trim(),
      );
    }
    if (provider.linkedinUrl != null &&
        provider.linkedinUrl!.trim().isNotEmpty) {
      final socialLinks = _ensureSocialLinks(common);
      _upsertSocialLink(
        socialLinks,
        platformLabel: 'LinkedIn',
        url: provider.linkedinUrl!.trim(),
      );
    }
    // include about side image override if provided
    if (provider.aboutSideImage != null &&
        provider.aboutSideImage!.isNotEmpty) {
      aboutSection['side_image1'] = provider.aboutSideImage;
    }
    aboutContact['email'] = provider.email ?? aboutContact['email'];
    aboutContact['location'] = provider.location ?? aboutContact['location'];
    aboutContact['phone'] = provider.phone ?? aboutContact['phone'];
    if (provider.contactRecipientEmail != null) {
      final normalized = provider.contactRecipientEmail!.trim();
      if (normalized.isEmpty) {
        common.remove('contact_form_email');
        aboutContact.remove('contact_form_email');
      } else {
        common['contact_form_email'] = normalized;
        aboutContact['contact_form_email'] = normalized;
      }
    }

    if (skillsProvider.skillsList.isNotEmpty) {
      _ensureMap(first, 'skills_section')['skills'] = _cloneList(
        skillsProvider.skillsList,
      );
    }
    if (educationProvider.educationList.isNotEmpty) {
      _ensureMap(first, 'education_section')['education_list'] = _cloneList(
        educationProvider.educationList,
      );
    }
    if (projectsProvider.projectsList.isNotEmpty) {
      _ensureMap(first, 'projects_section')['projects'] = _cloneList(
        projectsProvider.projectsList,
      );
    }
    if (experienceProvider.experienceList.isNotEmpty) {
      first['experience'] = _cloneList(experienceProvider.experienceList);
    }

    // Merge image/resume overrides from provider if available
    if (provider.profileImage1 != null && provider.profileImage1!.isNotEmpty) {
      common['profile_image1'] = provider.profileImage1;
    }
    if (provider.profileImage2 != null && provider.profileImage2!.isNotEmpty) {
      common['profile_image2'] = provider.profileImage2;
    }
    if (provider.resumeUrl != null) {
      final rv = provider.resumeUrl!.trim();
      if (rv.isEmpty) {
        _ensureMap(first, 'home_section')['resume'] = {'url': ''};
      } else {
        _ensureMap(first, 'home_section')['resume'] = {'url': rv};
      }
    }

    _mergeOptionalCommonMedia(
      common: common,
      profileImage1Override: provider.profileImage1,
      profileImage2Override: provider.profileImage2,
      resumeUrlOverride: provider.resumeUrl,
      githubUrlOverride: provider.githubUrl,
      linkedinUrlOverride: provider.linkedinUrl,
    );

    _mergeOptionalCommonMedia(
      common: common,
      profileImage1Override: profileImage1Override,
      profileImage2Override: profileImage2Override,
      resumeUrlOverride: resumeUrlOverride,
      githubUrlOverride: githubUrlOverride,
      linkedinUrlOverride: linkedinUrlOverride,
    );

    return snapshot;
  }

  static List<Map<String, dynamic>> buildKabeerSnapshot(
    BuildContext context,
    List<Map<String, dynamic>> baseCvData, {
    String? profileImage1Override,
    String? profileImage2Override,
    String? resumeUrlOverride,
    String? githubUrlOverride,
    String? linkedinUrlOverride,
  }) {
    final snapshot = _cloneCvData(baseCvData);
    final first = _ensureFirst(snapshot);
    final common = _ensureMap(first, 'common');
    final aboutSection = _ensureMap(first, 'about_section');
    final aboutContact = _ensureMap(aboutSection, 'contact');

    final provider = context.read<KabeerPortfolioProvider>();
    final skillsProvider = context.read<KabeerSkillsProvider>();
    final educationProvider = context.read<KabeerEducationProvider>();
    final projectsProvider = context.read<KabeerProjectsProvider>();
    final experienceProvider = context.read<KabeerExperienceProvider>();

    common['name'] = provider.name ?? common['name'];
    common['appbarname'] = provider.appBarName ?? common['appbarname'];
    common['profession'] = provider.profession ?? common['profession'];
    common['greeting'] = provider.greetingText ?? common['greeting'];
    common['email'] = provider.email ?? common['email'];
    common['location'] = provider.location ?? common['location'];
    common['phone'] = provider.phone ?? common['phone'];

    aboutSection['description'] =
        provider.abouttext ?? aboutSection['description'];
    if (provider.githubUrl != null && provider.githubUrl!.trim().isNotEmpty) {
      final socialLinks = _ensureSocialLinks(common);
      _upsertSocialLink(
        socialLinks,
        platformLabel: 'GitHub',
        url: provider.githubUrl!.trim(),
      );
    }
    if (provider.linkedinUrl != null &&
        provider.linkedinUrl!.trim().isNotEmpty) {
      final socialLinks = _ensureSocialLinks(common);
      _upsertSocialLink(
        socialLinks,
        platformLabel: 'LinkedIn',
        url: provider.linkedinUrl!.trim(),
      );
    }
    if (provider.aboutSideImage != null) {
      final normalized = provider.aboutSideImage!.trim();
      if (normalized.isEmpty) {
        aboutSection['side_image1'] = '';
      } else {
        aboutSection['side_image1'] = normalized;
      }
    }
    aboutContact['email'] = provider.email ?? aboutContact['email'];
    aboutContact['location'] = provider.location ?? aboutContact['location'];
    aboutContact['phone'] = provider.phone ?? aboutContact['phone'];
    if (provider.contactRecipientEmail != null) {
      final normalized = provider.contactRecipientEmail!.trim();
      if (normalized.isEmpty) {
        common.remove('contact_form_email');
        aboutContact.remove('contact_form_email');
      } else {
        common['contact_form_email'] = normalized;
        aboutContact['contact_form_email'] = normalized;
      }
    }

    if (skillsProvider.skillsList.isNotEmpty) {
      _ensureMap(first, 'skills_section')['skills'] = _cloneList(
        skillsProvider.skillsList,
      );
    }
    if (educationProvider.educationList.isNotEmpty) {
      _ensureMap(first, 'education_section')['education_list'] = _cloneList(
        educationProvider.educationList,
      );
    }
    if (projectsProvider.projectsList.isNotEmpty) {
      _ensureMap(first, 'projects_section')['projects'] = _cloneList(
        projectsProvider.projectsList,
      );
    }
    if (experienceProvider.experienceList.isNotEmpty) {
      first['experience'] = _cloneList(experienceProvider.experienceList);
    }

    _mergeOptionalCommonMedia(
      common: common,
      profileImage1Override: provider.profileImage1,
      profileImage2Override: provider.profileImage2,
      resumeUrlOverride: provider.resumeUrl,
      githubUrlOverride: provider.githubUrl,
      linkedinUrlOverride: provider.linkedinUrl,
    );

    _mergeOptionalCommonMedia(
      common: common,
      profileImage1Override: profileImage1Override,
      profileImage2Override: profileImage2Override,
      resumeUrlOverride: resumeUrlOverride,
      githubUrlOverride: githubUrlOverride,
      linkedinUrlOverride: linkedinUrlOverride,
    );

    final effectiveAboutImage = _pickNormalizedString([
      provider.aboutSideImage,
      provider.profileImage2,
      common['profile_image2'],
      common['profileImage2'],
    ]);

    if (effectiveAboutImage == null) {
      aboutSection.remove('side_image1');
    } else {
      aboutSection['side_image1'] = effectiveAboutImage;
    }

    return snapshot;
  }

  static List<Map<String, dynamic>> buildMainDashboardSnapshot(
    BuildContext _,
    List<Map<String, dynamic>> baseCvData, {
    String? nameOverride,
    String? appBarNameOverride,
    String? greetingOverride,
    String? professionOverride,
    String? aboutProfessionOverride,
    String? aboutDescriptionOverride,
    String? emailOverride,
    String? locationOverride,
    String? phoneOverride,
    String? profileImage1Override,
    String? profileImage2Override,
    String? aboutImageOverride,
    String? resumeUrlOverride,
    String? githubUrlOverride,
    String? linkedinUrlOverride,
    String? contactRecipientEmailOverride,
    List<Map<String, String>>? skillsOverride,
    List<Map<String, String>>? educationOverride,
    List<Map<String, String>>? projectsOverride,
    List<Map<String, String>>? experienceOverride,
  }) {
    final snapshot = _cloneCvData(baseCvData);
    final first = _ensureFirst(snapshot);
    final common = _ensureMap(first, 'common');
    final aboutSection = _ensureMap(first, 'about_section');
    final aboutContact = _ensureMap(aboutSection, 'contact');

    if (nameOverride != null && nameOverride.trim().isNotEmpty) {
      common['name'] = nameOverride.trim();
    }
    if (appBarNameOverride != null && appBarNameOverride.trim().isNotEmpty) {
      common['appbarname'] = appBarNameOverride.trim();
    }
    if (greetingOverride != null && greetingOverride.trim().isNotEmpty) {
      common['greeting'] = greetingOverride.trim();
    }
    if (professionOverride != null && professionOverride.trim().isNotEmpty) {
      common['profession'] = professionOverride.trim();
    }
    if (aboutProfessionOverride != null &&
        aboutProfessionOverride.trim().isNotEmpty) {
      aboutSection['profession'] = aboutProfessionOverride.trim();
    }
    if (aboutDescriptionOverride != null &&
        aboutDescriptionOverride.trim().isNotEmpty) {
      aboutSection['description'] = aboutDescriptionOverride.trim();
    }
    if (emailOverride != null && emailOverride.trim().isNotEmpty) {
      final normalized = emailOverride.trim();
      common['email'] = normalized;
      aboutContact['email'] = normalized;
    }
    if (locationOverride != null && locationOverride.trim().isNotEmpty) {
      final normalized = locationOverride.trim();
      common['location'] = normalized;
      aboutContact['location'] = normalized;
    }
    if (phoneOverride != null && phoneOverride.trim().isNotEmpty) {
      final normalized = phoneOverride.trim();
      common['phone'] = normalized;
      aboutContact['phone'] = normalized;
    }
    if (contactRecipientEmailOverride != null) {
      final normalized = contactRecipientEmailOverride.trim();
      if (normalized.isEmpty) {
        common.remove('contact_form_email');
        aboutContact.remove('contact_form_email');
      } else {
        common['contact_form_email'] = normalized;
        aboutContact['contact_form_email'] = normalized;
      }
    }

    if (skillsOverride != null) {
      _ensureMap(first, 'skills_section')['skills'] = _cloneList(
        skillsOverride,
      );
    }
    if (educationOverride != null) {
      _ensureMap(first, 'education_section')['education_list'] = _cloneList(
        educationOverride,
      );
    }
    if (projectsOverride != null) {
      _ensureMap(first, 'projects_section')['projects'] = _cloneList(
        projectsOverride,
      );
    }
    if (experienceOverride != null) {
      first['experience'] = _cloneList(experienceOverride);
    }

    _mergeOptionalCommonMedia(
      common: common,
      profileImage1Override: profileImage1Override,
      profileImage2Override: profileImage2Override,
      resumeUrlOverride: resumeUrlOverride,
      githubUrlOverride: githubUrlOverride,
      linkedinUrlOverride: linkedinUrlOverride,
    );

    final effectiveAboutImage = _pickNormalizedString([
      aboutImageOverride,
      profileImage1Override,
      common['profile_image1'],
      common['profileImage1'],
    ]);

    if (effectiveAboutImage == null) {
      aboutSection.remove('side_image1');
    } else {
      aboutSection['side_image1'] = effectiveAboutImage;
    }

    return snapshot;
  }

  static List<Map<String, dynamic>> buildPortfolioScreenSnapshot({
    required List<Map<String, dynamic>> baseCvData,
    String? greetingOverride,
    String? nameOverride,
    String? appBarNameOverride,
    String? professionOverride,
    String? profileImage1Override,
    String? profileImage2Override,
    String? resumeUrlOverride,
    String? githubUrlOverride,
    String? linkedinUrlOverride,
    String? aboutNameOverride,
    String? aboutProfessionOverride,
    String? aboutDescriptionOverride,
    String? aboutEmailOverride,
    String? aboutLocationOverride,
    String? aboutPhoneOverride,
    String? aboutImageOverride,
    String? contactRecipientEmailOverride,
    List<Map<String, String>>? skillsOverride,
    List<Map<String, String>>? educationOverride,
    List<Map<String, String>>? projectsOverride,
    List<Map<String, String>>? experienceOverride,
  }) {
    final snapshot = _cloneCvData(baseCvData);
    final first = _ensureFirst(snapshot);
    final common = _ensureMap(first, 'common');
    final aboutSection = _ensureMap(first, 'about_section');
    final aboutContact = _ensureMap(aboutSection, 'contact');

    if (greetingOverride != null && greetingOverride.trim().isNotEmpty) {
      common['greeting'] = greetingOverride.trim();
    }
    if (nameOverride != null && nameOverride.trim().isNotEmpty) {
      common['name'] = nameOverride.trim();
    }
    if (appBarNameOverride != null && appBarNameOverride.trim().isNotEmpty) {
      common['appbarname'] = appBarNameOverride.trim();
    }
    if (professionOverride != null && professionOverride.trim().isNotEmpty) {
      common['profession'] = professionOverride.trim();
    }
    if (aboutNameOverride != null && aboutNameOverride.trim().isNotEmpty) {
      aboutSection['name'] = aboutNameOverride.trim();
    }
    if (aboutProfessionOverride != null &&
        aboutProfessionOverride.trim().isNotEmpty) {
      aboutSection['profession'] = aboutProfessionOverride.trim();
    }
    if (aboutDescriptionOverride != null &&
        aboutDescriptionOverride.trim().isNotEmpty) {
      aboutSection['description'] = aboutDescriptionOverride.trim();
    }
    if (aboutEmailOverride != null && aboutEmailOverride.trim().isNotEmpty) {
      final normalized = aboutEmailOverride.trim();
      common['email'] = normalized;
      aboutContact['email'] = normalized;
    }
    if (aboutLocationOverride != null &&
        aboutLocationOverride.trim().isNotEmpty) {
      final normalized = aboutLocationOverride.trim();
      common['location'] = normalized;
      aboutContact['location'] = normalized;
    }
    if (aboutPhoneOverride != null && aboutPhoneOverride.trim().isNotEmpty) {
      final normalized = aboutPhoneOverride.trim();
      common['phone'] = normalized;
      aboutContact['phone'] = normalized;
    }
    if (contactRecipientEmailOverride != null) {
      final normalized = contactRecipientEmailOverride.trim();
      if (normalized.isEmpty) {
        common.remove('contact_form_email');
        aboutContact.remove('contact_form_email');
      } else {
        common['contact_form_email'] = normalized;
        aboutContact['contact_form_email'] = normalized;
      }
    }
    if (skillsOverride != null) {
      _ensureMap(first, 'skills_section')['skills'] = _cloneList(
        skillsOverride,
      );
    }
    if (educationOverride != null) {
      _ensureMap(first, 'education_section')['education_list'] = _cloneList(
        educationOverride,
      );
    }
    if (projectsOverride != null) {
      _ensureMap(first, 'projects_section')['projects'] = _cloneList(
        projectsOverride,
      );
    }
    if (experienceOverride != null) {
      first['experience'] = _cloneList(experienceOverride);
    }

    _mergeOptionalCommonMedia(
      common: common,
      profileImage1Override: profileImage1Override,
      profileImage2Override: profileImage2Override,
      resumeUrlOverride: resumeUrlOverride,
      githubUrlOverride: githubUrlOverride,
      linkedinUrlOverride: linkedinUrlOverride,
    );

    if (aboutImageOverride != null) {
      final normalized = aboutImageOverride.trim();
      if (normalized.isEmpty) {
        aboutSection.remove('side_image1');
      } else {
        aboutSection['side_image1'] = normalized;
      }
    }

    return snapshot;
  }

  static void _mergeOptionalCommonMedia({
    required Map<String, dynamic> common,
    String? profileImage1Override,
    String? profileImage2Override,
    String? resumeUrlOverride,
    String? githubUrlOverride,
    String? linkedinUrlOverride,
  }) {
    if (profileImage1Override != null) {
      final normalized = profileImage1Override.trim();
      if (normalized.isEmpty) {
        common.remove('profile_image1');
      } else {
        common['profile_image1'] = normalized;
      }
    }

    if (profileImage2Override != null) {
      final normalized = profileImage2Override.trim();
      if (normalized.isEmpty) {
        common.remove('profile_image2');
      } else {
        common['profile_image2'] = normalized;
      }
    }

    if (resumeUrlOverride != null) {
      final normalized = resumeUrlOverride.trim();
      if (normalized.isEmpty) {
        common.remove('resume_url');
        common.remove('resumeUrl');
      } else {
        common['resume_url'] = normalized;
      }
    }

    if (githubUrlOverride != null || linkedinUrlOverride != null) {
      final socialLinks = _ensureSocialLinks(common);

      if (githubUrlOverride != null) {
        _upsertSocialLink(
          socialLinks,
          platformLabel: 'GitHub',
          url: githubUrlOverride.trim(),
        );
      }

      if (linkedinUrlOverride != null) {
        _upsertSocialLink(
          socialLinks,
          platformLabel: 'LinkedIn',
          url: linkedinUrlOverride.trim(),
        );
      }
    }
  }

  static List<Map<String, dynamic>> _cloneCvData(
    List<Map<String, dynamic>> baseCvData,
  ) {
    final encoded = jsonEncode(baseCvData);
    final decoded = jsonDecode(encoded);
    if (decoded is! List) {
      return <Map<String, dynamic>>[];
    }

    return decoded
        .whereType<Map>()
        .map(
          (item) => item.map((key, value) => MapEntry(key.toString(), value)),
        )
        .toList();
  }

  static List<dynamic> _cloneList(List<dynamic> list) {
    return jsonDecode(jsonEncode(list)) as List<dynamic>;
  }

  static String? _pickNormalizedString(List<dynamic> values) {
    for (final value in values) {
      final normalized = value?.toString().trim();
      if (normalized != null &&
          normalized.isNotEmpty &&
          normalized.toLowerCase() != 'null') {
        return normalized;
      }
    }
    return null;
  }

  static Map<String, dynamic> _ensureFirst(List<Map<String, dynamic>> cvData) {
    if (cvData.isEmpty) {
      final first = <String, dynamic>{};
      cvData.add(first);
      return first;
    }
    return cvData.first;
  }

  static Map<String, dynamic> _ensureMap(
    Map<String, dynamic> parent,
    String key,
  ) {
    final existing = parent[key];
    if (existing is Map<String, dynamic>) {
      return existing;
    }
    if (existing is Map) {
      final mapped = existing.map(
        (mapKey, value) => MapEntry(mapKey.toString(), value),
      );
      parent[key] = mapped;
      return mapped;
    }

    final created = <String, dynamic>{};
    parent[key] = created;
    return created;
  }

  static List<Map<String, dynamic>> _ensureSocialLinks(
    Map<String, dynamic> common,
  ) {
    final existing = common['social_links'];
    if (existing is List) {
      final mapped = existing
          .whereType<Map>()
          .map(
            (item) => item.map((key, value) => MapEntry(key.toString(), value)),
          )
          .toList();
      common['social_links'] = mapped;
      return mapped;
    }

    final created = <Map<String, dynamic>>[];
    common['social_links'] = created;
    return created;
  }

  static void _upsertSocialLink(
    List<Map<String, dynamic>> socialLinks, {
    required String platformLabel,
    required String url,
  }) {
    final normalizedPlatform = platformLabel.toLowerCase();
    final index = socialLinks.indexWhere((link) {
      final platform = link['platform']?.toString().toLowerCase() ?? '';
      final existingUrl = link['url']?.toString().toLowerCase() ?? '';
      return platform.contains(normalizedPlatform) ||
          existingUrl.contains(normalizedPlatform);
    });

    if (url.isEmpty) {
      if (index != -1) {
        socialLinks.removeAt(index);
      }
      return;
    }

    final payload = <String, dynamic>{'platform': platformLabel, 'url': url};

    if (index == -1) {
      socialLinks.add(payload);
      return;
    }

    socialLinks[index] = {...socialLinks[index], ...payload};
  }
}
