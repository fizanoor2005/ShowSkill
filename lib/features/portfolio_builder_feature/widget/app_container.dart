
import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart' show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class AppContainer extends StatelessWidget {
  final String image, text;
  const AppContainer({super.key, required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return InkWell(
      onTap: () {},
      splashColor: AppColors.bg1,
      hoverColor: AppColors.bg1,
      focusColor: AppColors.bg1,
      hoverDuration: Duration(milliseconds: 200),
      child: AnimatedContainer(
        width: size.width < 465 ? 150 : 140,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.black,
              spreadRadius: 0.2,
              blurRadius: 6.1,
              offset: Offset(2.1, 3.1),
            ),
          ],
          borderRadius: BorderRadius.circular(20),
          color: AppColors.white,
        ),
        duration: Duration(milliseconds: 1400),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: AppColors.black,
              backgroundImage: NetworkImage(image),
            ),
            SizedBox(height: 20),
            CustomTextAlart(
              text,
              style: AppTextStyles.simpletextStyle(
                color: AppColors.black,
                fontsize: 20,
              ),
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
