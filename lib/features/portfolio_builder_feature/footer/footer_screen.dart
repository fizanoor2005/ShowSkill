import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_asset.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterScreen extends StatelessWidget {
  final Function(int) onTap;
  final List<Map<String, dynamic>> navigationItems;
  final String portfolioName;
  final String email;
  final String phone;
  final String location;
  final bool showEmailIcon;
  final String? githubUrl;
  final String? linkedinUrl;
  final bool showTemplateSocialIcons;

  const FooterScreen({
    super.key,
    required this.onTap,
    required this.navigationItems,
    required this.portfolioName,
    required this.email,
    required this.phone,
    required this.location,
    this.showEmailIcon = false,
    this.githubUrl,
    this.linkedinUrl,
    this.showTemplateSocialIcons = false,
  });

  bool _isVisibleText(String value) {
    final normalized = value.trim();
    return normalized.isNotEmpty && normalized.toLowerCase() != 'null';
  }

  bool _isValidUrl(String? value) {
    if (value == null) return false;
    final url = value.trim();
    return url.startsWith('http://') || url.startsWith('https://');
  }

  Widget _buildSocialIcon(String? url, String asset, {double radius = 20.0}) {
    return InkWell(
      onTap: _isValidUrl(url) ? () => _launchUrl(url!) : null,
      child: CircleAvatar(
        backgroundColor: AppColors.bg,
        maxRadius: radius,
        child: Image.asset(asset, fit: BoxFit.cover, height: 26.0, width: 26.0),
      ),
    );
  }

  List<Widget> _buildQuickLinks({required double fontSize}) {
    return navigationItems.map((item) {
      final label = item['label']?.toString() ?? '';
      final index = item['index'] as int?;

      return TextButton(
        onPressed: index == null ? null : () => onTap(index),
        child: Text(
          label,
          style: AppTextStyles.monteseratStyle(
            color: AppColors.bg,
            fontsize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }).toList();
  }

  List<Widget> _buildSocialIcons({
    double spacing = 10.0,
    double radius = 20.0,
  }) {
    final items = <Widget>[];
    final showPreviewPlaceholders =
        showTemplateSocialIcons &&
        !_isValidUrl(githubUrl) &&
        !_isValidUrl(linkedinUrl);

    if (_isValidUrl(githubUrl) || showPreviewPlaceholders) {
      items.add(_buildSocialIcon(githubUrl, AppAsset.github, radius: radius));
    }

    if (_isValidUrl(linkedinUrl) || showPreviewPlaceholders) {
      if (items.isNotEmpty) {
        items.add(SizedBox(width: spacing));
      }
      items.add(
        _buildSocialIcon(linkedinUrl, AppAsset.linked, radius: radius),
      );
    }

    return items;
  }

  Widget _buildSectionCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: const Color(0xffF6FAFF),
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(color: const Color(0x22007BA7), width: 1.0),
      ),
      child: child,
    );
  }

  Widget _buildContactInfo(double titleSize, double valueSize) {
    final socialIcons = _buildSocialIcons();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Info',
          style: AppTextStyles.monteseratStyle(
            color: AppColors.black,
            fontsize: titleSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10.0),
        if (_isVisibleText(phone))
          Row(
            children: [
              const Icon(Icons.call),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  phone,
                  style: AppTextStyles.monteseratStyle(
                    color: AppColors.bg,
                    fontsize: valueSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        if (_isVisibleText(phone)) const SizedBox(height: 6.0),
        if (_isVisibleText(email))
          Row(
            children: [
              const Icon(Icons.email),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  email,
                  style: AppTextStyles.monteseratStyle(
                    color: AppColors.bg,
                    fontsize: valueSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        if (_isVisibleText(email)) const SizedBox(height: 6.0),
        if (_isVisibleText(location))
          Row(
            children: [
              const Icon(Icons.location_on),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  location,
                  style: AppTextStyles.monteseratStyle(
                    color: AppColors.bg,
                    fontsize: valueSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        if (socialIcons.isNotEmpty) ...[
          const SizedBox(height: 10.0),
          Wrap(children: socialIcons),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;
    final title = _isVisibleText(portfolioName)
        ? '$portfolioName portfolio'
        : 'Portfolio';

    return SingleChildScrollView(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            if (s.width >= 1000)
              Padding(
                padding: const EdgeInsets.fromLTRB(22.0, 22.0, 22.0, 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: _buildSectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppTextStyles.monteseratStyle(
                                color: AppColors.black,
                                fontsize: 20.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10.0),
                            Text(
                              'Thank you for watching my portfolio.',
                              style: AppTextStyles.monteseratStyle(
                                color: AppColors.black,
                                fontsize: 16.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10.0),
                            Text(
                              'The future belongs to those who code it.',
                              style: AppTextStyles.monteseratStyle(
                                color: AppColors.bg.withOpacity(0.8),
                                fontsize: 25.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 15.0),
                            Text(
                              'Let us build something amazing together.',
                              style: AppTextStyles.monteseratStyle(
                                color: AppColors.bg,
                                fontsize: 16.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 30.0),
                    Expanded(
                      flex: 3,
                      child: _buildSectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Quick links',
                              style: AppTextStyles.monteseratStyle(
                                color: AppColors.black,
                                fontsize: 20.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 5.0),
                            ..._buildQuickLinks(fontSize: 18.0),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 30.0),
                    Expanded(
                      flex: 3,
                      child: _buildSectionCard(
                        child: _buildContactInfo(25.0, 16.0),
                      ),
                    ),
                  ],
                ),
              ),
            if (s.width < 1000 && s.width > 659)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10.0,
                ),
                child: _buildSectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.black,
                          fontsize: 20.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        'Thank you for watching my portfolio.',
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.black,
                          fontsize: 16.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        'The future belongs to those who code it.',
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.bg.withOpacity(0.8),
                          fontsize: 20.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14.0),
                      Text(
                        'Quick links',
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.black,
                          fontsize: 20.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Wrap(children: _buildQuickLinks(fontSize: 18.0)),
                      const SizedBox(height: 12.0),
                      _buildContactInfo(25.0, 16.0),
                    ],
                  ),
                ),
              ),
            if (s.width <= 659)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 10.0,
                ),
                child: _buildSectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.black,
                          fontsize: s.width < 177 ? 18.0 : 20.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        'Thank you for watching my portfolio.',
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.black,
                          fontsize: s.width < 177 ? 14.0 : 16.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        'The future belongs to those who code it.',
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.bg.withOpacity(0.8),
                          fontsize: s.width < 227 ? 20.0 : 25.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12.0),
                      Text(
                        'Quick links',
                        style: AppTextStyles.monteseratStyle(
                          color: AppColors.black,
                          fontsize: 20.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Wrap(children: _buildQuickLinks(fontSize: 18.0)),
                      const SizedBox(height: 12.0),
                      _buildContactInfo(20.0, s.width < 195 ? 14.0 : 16.0),
                    ],
                  ),
                ),
              ),
            Container(
              height: s.width < 600 ? 68.0 : 74.0,
              width: double.infinity,
              color: AppColors.Theme,
              padding: EdgeInsets.symmetric(
                horizontal: s.width < 307 ? 0.0 : 40.0,
              ),
              child: Row(
                children: [
                  Text(
                    'ThankYou',
                    style: AppTextStyles.HeadingStyle(
                      color: Colors.white,
                      fontWeight: s.width < 270
                          ? FontWeight.w400
                          : FontWeight.bold,
                      fontsize: s.width < 407 ? 25.0 : 30.0,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () => onTap(0),
                    child: Container(
                      height: 40.0,
                      width: 40.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: AppColors.bg,
                      ),
                      child: const Icon(
                        Icons.arrow_upward,
                        size: 25.0,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
