
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:showskill/core/controller/resume_controller.dart';
import 'package:showskill/features/cv_builder_feature/widget/templates_section.dart';
import 'package:provider/provider.dart';

class UploadSection extends StatelessWidget {
  final String fileName;
  final bool isClicked;
  final bool isHovered;
  final VoidCallback onFilePick;
  final Function(bool) onHover;
  final Function(bool) onTapStatus;

  const UploadSection({
    super.key,
    required this.fileName,
    required this.isClicked,
    required this.isHovered,
    required this.onFilePick,
    required this.onHover,
    required this.onTapStatus,
  });

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ResumeController>();

    return
     LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        final isTablet =
            constraints.maxWidth >= 600 && constraints.maxWidth < 1200;
        final double horizontalPadding = isMobile ? 12 : 20;
        final double verticalSpacing = isMobile ? 16 : 20;

        return Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: isMobile ? 500 : 640,
            maxWidth: isMobile ? double.infinity : 680,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              12,
            ), // Increased for better look
            border: Border.all(
              color: Colors.grey.shade300,
            ), // Softer border color
            color: Colors.white,
          ),
          child: Column(
            children: [
              // Header
              _buildHeader(isMobile),

              // Description
              _buildDescription(isMobile),

              SizedBox(height: verticalSpacing),

              // Upload Area with Loading State
              if (controller.isUploading)
                _buildUploadingState(isMobile)
              else
                _buildUploadArea(isMobile, isTablet),

              SizedBox(height: verticalSpacing),

              // File Name Display
              _buildFileNameSection(isMobile, controller),

              SizedBox(height: verticalSpacing),

              // Tips Section
              _buildTipsSection(isMobile, horizontalPadding),

              Padding(
                padding: EdgeInsets.all(isMobile ? 12 : 16),
                child: Divider(
                  color: Colors.grey.shade200, // Softer divider color
                  thickness: 1,
                ),
              ),

              // Start from Scratch Option
              _buildStartFromScratch(isMobile, context),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: const Color(0xff4B2AA4).withOpacity(0.05),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.hoverOrange,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.file_upload_outlined,
              color: Colors.white,
              size: isMobile ? 20 : 24,
            ),
          ),
          SizedBox(width: isMobile ? 12 : 16),
          Expanded(
            child: Text(
              'Upload Your Resume',
              style: TextStyle(
                fontWeight: FontWeight.w600, // Slightly bolder
                fontSize: isMobile ? 20 : 24, // Slightly larger
                // color: const Color(0xff4B2AA4),
                color: AppColors.hoverOrange,
                //// Brand color
                fontFamily: 'Sora',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(bool isMobile) {
    return Padding(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      child: Text(
        'Upload your existing resume to automatically extract and fill in your information. We support PDF, Word documents (.doc/.docx), and text files with maximum file size of 10MB.',
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: isMobile
              ? 14
              : 16, // Slightly larger for better readability
          color: Colors.grey.shade700, // Softer text color
          fontFamily: 'Sora',
          height: 1.5, // Better line height
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildUploadingState(bool isMobile) {
    return Container(
      height: isMobile ? 160 : 220,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: isMobile ? 40 : 50,
            height: isMobile ? 40 : 50,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(
                const Color(0xff4B2AA4),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 20 : 24),
          Text(
            'Processing Your Resume...',
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              color: const Color(0xff4B2AA4),
              fontFamily: 'Sora',
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 30),
            child: Text(
              'We are extracting information from your resume. This may take a few moments.',
              style: TextStyle(
                fontSize: isMobile ? 12 : 14,
                color: Colors.grey.shade600,
                fontFamily: 'Sora',
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadArea(bool isMobile, bool isTablet) {
    return InkWell(
      onTap: onFilePick,
      onTapDown: (_) => onTapStatus(true),
      onTapUp: (_) => onTapStatus(false),
      onTapCancel: () => onTapStatus(false),
      onHover: (hovering) => onHover(hovering),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity, // پورے width پر hover ہوگا
        margin: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
        child: DottedBorder(
          color: isHovered
              ? AppColors
                    .hoverOrange // Dotted border پر orange hover color
              : isClicked
              ? const Color(0xff4B2AA4)
              : Colors.grey.shade400,
          strokeWidth: isHovered ? 2.0 : 1.0, // Hover پر thick border
          dashPattern: const [6, 3],
          borderType: BorderType.RRect,
          radius: const Radius.circular(12),
          child: Container(
            height: isMobile ? 160 : 220,
            width: double.infinity, // پورے available width پر ہوگا
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: isHovered
                  ? AppColors.hoverOrange.withOpacity(
                      0.1,
                    ) // Background پر بھی hover effect
                  : isClicked
                  ? const Color(0xff4B2AA4).withOpacity(0.05)
                  : Colors.transparent,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(isMobile ? 16 : 20),
                  decoration: BoxDecoration(
                    color: isHovered
                        ? AppColors.hoverOrange.withOpacity(
                            0.2,
                          ) // Icon container پر بھی hover effect
                        : const Color(0xff4B2AA4).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.cloud_upload_outlined,
                    color: isHovered
                        ? AppColors
                              .hoverOrange // Icon color بھی orange on hover
                        : const Color(0xff4B2AA4),
                    size: isMobile ? 32 : 40,
                  ),
                ),
                SizedBox(height: isMobile ? 16 : 20),
                Text(
                  'Drop your resume here or click to browse',
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 16,
                    color: isHovered
                        ? AppColors
                              .hoverOrange // Text color بھی orange on hover
                        : const Color(0xff4B2AA4),
                    fontFamily: 'Sora',
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: isMobile ? 8 : 12),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 30),
                  child: Text(
                    'Supports: PDF, DOC, DOCX, TXT • Max: 10MB',
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 14,
                      color: isHovered
                          ? AppColors.hoverOrange.withOpacity(
                              0.8,
                            ) // Subtext پر بھی hover effect
                          : Colors.grey.shade600,
                      fontFamily: 'Sora',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFileNameSection(bool isMobile, ResumeController controller) {
    return InkWell(
      onTap: onFilePick,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: isMobile ? 50 : 56,
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: const Color(0xff4B2AA4),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff4B2AA4).withOpacity(0.3),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon(
            //   fileName.isNotEmpty ? Icons.check_circle : Icons.file_present_outlined,
            //   color: Colors.white,
            //   size: isMobile ? 20 : 22,
            // ),
            SizedBox(width: isMobile ? 12 : 16),
            Expanded(
              child: Center(
                child: Text(
                  fileName.isNotEmpty ? fileName : 'Choose File',
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 16,
                    color: Colors.white,
                    fontFamily: 'Sora',
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            if (fileName.isNotEmpty) ...[
              SizedBox(width: isMobile ? 8 : 12),
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.green.shade400,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: Colors.white,
                  size: isMobile ? 14 : 16,
                ),
              ),
              SizedBox(width: isMobile ? 12 : 16),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTipsSection(bool isMobile, double horizontalPadding) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: horizontalPadding),
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xff4B2AA4).withOpacity(0.05),
        border: Border.all(color: const Color(0xff4B2AA4).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                color: const Color(0xff4B2AA4),
                size: isMobile ? 18 : 20,
              ),
              SizedBox(width: 8),
              Text(
                'Tips for Better Results',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: isMobile ? 14 : 16,
                  color: const Color(0xff4B2AA4),
                  fontFamily: 'Sora',
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 12 : 16),
          _buildTip(
            '• Use a well-structured resume with clear section headers',
            isMobile,
          ),
          _buildTip(
            '• Ensure text is selectable (not scanned images)',
            isMobile,
          ),
          _buildTip(
            '• Include sections like Experience, Education, and Skills',
            isMobile,
          ),
          _buildTip(
            '• Text files (.txt) often give the best parsing results',
            isMobile,
          ),
          _buildTip(
            '• Check Edit Resume tab to review and edit extracted data',
            isMobile,
          ),
        ],
      ),
    );
  }

  Widget _buildStartFromScratch(bool isMobile, BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: isMobile ? 20 : 24,
        left: isMobile ? 16 : 24,
        right: isMobile ? 16 : 24,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Don't have a resume file?",
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              color: Colors.grey.shade700,
              fontFamily: 'Sora',
            ),
          ),
          SizedBox(width: 4),
          GestureDetector(
            onTap: () {
              final controller = context.read<ResumeController>();
              controller.setSelectedIndex(1);
            },
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: const Color(0xff4B2AA4),
                      width: 2,
                    ),
                  ),
                ),
                child: Text(
                  "Start from scratch",
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 16,
                    color: const Color(0xff4B2AA4),
                    fontFamily: 'Sora',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String text, bool isMobile) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: isMobile ? 12 : 14,
                color: const Color(0xff4B2AA4),
                fontFamily: 'Sora',
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}