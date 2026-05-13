import "package:flutter/material.dart";
import "package:showskill/features/portfolio_builder_feature/widget/app_colors.dart"
    show AppColors;
import "package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart";

class CustomEducationCard extends StatelessWidget {
  final double? height;
  final String title;
  final String year;
  final String school;

  const CustomEducationCard({
    super.key,
    this.height,
    this.title = '',
    this.school = '',
    this.year = '',
  });

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;
    final double horizontalPadding = s.width < 247 ? 10.0 : 14.0;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.0),
        side: BorderSide(color: AppColors.black.withOpacity(0.12), width: 1.0),
      ),
      child: Container(
        constraints: BoxConstraints(
          minHeight: height ?? (s.width < 450 ? 132 : 144),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 12.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.headerTextStyle(
                color: AppColors.Theme,
                fontWeight: FontWeight.bold,
                fontsize: s.width < 369 ? 15.0 : 18.0,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              school,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.simpletextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.w500,
                fontsize: s.width < 369 ? 12.0 : 14.0,
              ),
            ),
            const SizedBox(height: 8.0),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.calendar_month_rounded,
                  size: s.width < 369 ? 13.0 : 14.0,
                  color: AppColors.Theme,
                ),
                const SizedBox(width: 6.0),
                Expanded(
                  child: Text(
                    year,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.monteseratStyle(
                      color: AppColors.black.withOpacity(0.75),
                      fontsize: s.width < 369 ? 12.0 : 14.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
