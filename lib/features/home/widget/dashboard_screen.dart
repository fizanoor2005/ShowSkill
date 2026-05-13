
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:showskill/features/home/widget/upload_resume.dart';
// import 'package:cv_design/view/upload_resume.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String selectedLabel = 'Dashboard'; // default selected sidebar item

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    final List<String> titles = [
      "Total Jobs",
      "Published",
      "Total Views",
      "Draft",
    ];
    final List<String> values = ["24", "10", "350", "06"];
    final List<IconData> iconsList = [
      Icons.insert_drive_file,
      Icons.remove_red_eye,
      Icons.remove_red_eye,
      Icons.edit_document,
    ];
    final List<Color> iconsColors = [
      Color(0xFF4A8CFF),
      Color(0xFF2ECC71),
      Color(0xFF9B59B6),
      Color(0xFFF39C12),
    ];

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: isMobile ? 72.w : 220.w,
            color: Colors.white,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 48.h,
                      child: Center(
                        child: Container(
                          width: isMobile ? 36.w : 48.w,
                          height: isMobile ? 36.w : 48.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF4FF),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Image.asset(
                            'assets/images/image.png', // apni image ka path
                            width: 40.w,
                            height: 40.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    _SidebarItem(
                      icon: Icons.dashboard,
                      label: 'Dashboard',
                      selected: selectedLabel == 'Dashboard',
                      onTap: () {
                        setState(() {
                          selectedLabel = 'Dashboard';
                        });
                      },
                    ),
                    SizedBox(height: 5.h),
                    _SidebarItem(
                      icon: Icons.description,
                      label: 'My CVs',
                      selected: selectedLabel == 'My CVs',
                      onTap: () {
                        setState(() {
                          selectedLabel = 'My CVs';
                        });
                      },
                    ),
                    SizedBox(height: 5.h),
                    _SidebarItem(
                      icon: Icons.grid_view,
                      label: 'Templates',
                      selected: selectedLabel == 'Templates',
                      onTap: () {
                        setState(() {
                          selectedLabel = 'Templates';
                        });
                      },
                    ),
                    SizedBox(height: 5.h),
                    _SidebarItem(
                      icon: Icons.settings,
                      label: 'Account Settings',
                      selected: selectedLabel == 'Account Settings',
                      onTap: () {
                        setState(() {
                          selectedLabel = 'Account Settings';
                        });
                      },
                    ),
                    SizedBox(height: 5.h),
                    _SidebarItem(
                      icon: Icons.help_outline,
                      label: 'Help & Support',
                      selected: selectedLabel == 'Help & Support',
                      onTap: () {
                        setState(() {
                          selectedLabel = 'Help & Support';
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Main content
          Expanded(
            child: Column(
              children: [
                // Top AppBar
                Container(
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  height: 70.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left logo
                      Spacer(),
                      // Right buttons
                      Row(
                        children: [
                          Text('Dashboard', style: TextStyle(fontSize: 13.sp)),
                          SizedBox(width: 12.w),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Help',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          OutlinedButton.icon(
                            onPressed: () {},

                            label: Text(
                              'Logout',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.black,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: BorderSide(color: Colors.black),
                            ),
                          ),
                          SizedBox(width: 30.w),
                        ],
                      ),
                    ],
                  ),
                ),

                // Scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      vertical: 18.h,
                      horizontal: 20.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Search Field
                        Row(
                          children: [
                            Container(
                              height: 42.h,
                              width: 500.w,
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.search,
                                    size: 18.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: TextField(
                                      decoration: InputDecoration.collapsed(
                                        hintText: 'Search your CVs...',
                                        hintStyle: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Icon(Icons.notifications_outlined, size: 20),
                            SizedBox(width: 15),
                            CircleAvatar(
                              maxRadius: 15,
                              backgroundColor: Colors.indigo.shade400,
                              child: const Text(
                                'JD',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 18.h),

                        // Stats cards
                        Wrap(
                          runSpacing: 12.h,
                          spacing: 12.w,
                          children: List.generate(4, (index) {
                            return SizedBox(
                              width: isMobile
                                  ? (MediaQuery.of(context).size.width - 100.w)
                                  : 285.w,
                              child: Card(
                                color: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  side: BorderSide(
                                    color: Colors.grey.shade300,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 28.h,
                                    horizontal: 16.w,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            titles[index],
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                          Icon(
                                            iconsList[index],
                                            size: 15.sp,
                                            color: iconsColors[index],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 18.h),
                                      Text(
                                        values[index],
                                        style: TextStyle(fontSize: 22.sp),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),

                        SizedBox(height: 26.h),

                        // My Projects header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'My Projects',
                              style: TextStyle(fontSize: 19.sp),
                            ),
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => UploadResume(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.add, color: Colors.white),
                              label: const Text(
                                'Create New CV',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 14.h),

                        // Projects grid with hover effect
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final crossAxisCount = isMobile
                                ? 1
                                : (constraints.maxWidth ~/ 360).clamp(1, 4);

                            return GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: crossAxisCount,
                                    crossAxisSpacing: 18.w,
                                    mainAxisSpacing: 18.h,
                                    childAspectRatio: 1.05,
                                  ),
                              itemCount: 3,
                              itemBuilder: (context, index) {
                                final headerColors = [
                                  LinearGradient(
                                    colors: [
                                      Color(0xFF1E90FF),
                                      Color(0xFF3B82F6),
                                    ],
                                  ),
                                  LinearGradient(
                                    colors: [
                                      Color(0xFF7C3AED),
                                      Color(0xFF8B5CF6),
                                    ],
                                  ),
                                  LinearGradient(
                                    colors: [
                                      Color(0xFF2D3748),
                                      Color(0xFF1F2937),
                                    ],
                                  ),
                                ];

                                final header = Container(
                                  height: 180.h,
                                  decoration: BoxDecoration(
                                    gradient:
                                        headerColors[index %
                                            headerColors.length],
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12.r),
                                    ),
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.description,
                                          size: 36.sp,
                                          color: Colors.white60,
                                        ),
                                        SizedBox(height: 6.h),
                                        Text(
                                          'CV Preview',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );

                                return _HoverCard(
                                  child: Column(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(12.r),
                                        ),
                                        child: header,
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 14.w,
                                            vertical: 12.h,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 50.h),
                                              Text(
                                                index == 0
                                                    ? 'Software Engineer CV'
                                                    : index == 1
                                                    ? 'Creative Portfolio'
                                                    : 'Minimal Resume',
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              SizedBox(height: 6.h),
                                              Text(
                                                index == 0
                                                    ? 'johndoe.showskill.com'
                                                    : index == 1
                                                    ? 'creative-john.showskill.com'
                                                    : 'minimal-cv.showskill.com',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.grey.shade600,
                                                ),
                                              ),
                                              SizedBox(height: 8.h),
                                              Wrap(
                                                spacing: 8.w,
                                                runSpacing: 6.h,
                                                children: [
                                                  Chip(
                                                    label: Text(
                                                      index == 1
                                                          ? 'Draft'
                                                          : 'Published',
                                                      style: TextStyle(
                                                        fontSize: 11.sp,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    backgroundColor:
                                                        Colors.black,
                                                  ),
                                                  Text(
                                                    '${(index + 1) * 127} views',
                                                    style: TextStyle(
                                                      fontSize: 11.sp,
                                                      color:
                                                          Colors.grey.shade600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 10.h),

                                              // Buttons with white background & black text
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: OutlinedButton.icon(
                                                      onPressed: () {},
                                                      icon: Icon(
                                                        Icons.remove_red_eye,
                                                        size: 16.sp,
                                                        color: Colors.black,
                                                      ),
                                                      label: Text(
                                                        'View',
                                                        style: TextStyle(
                                                          fontSize: 12.sp,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      style:
                                                          OutlinedButton.styleFrom(
                                                            backgroundColor:
                                                                Colors.white,
                                                            side: BorderSide(
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 8.w),
                                                  Expanded(
                                                    child: OutlinedButton.icon(
                                                      onPressed: () {},
                                                      icon: Icon(
                                                        Icons.edit,
                                                        size: 16.sp,
                                                        color: Colors.black,
                                                      ),
                                                      label: Text(
                                                        'Edit',
                                                        style: TextStyle(
                                                          fontSize: 12.sp,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      style:
                                                          OutlinedButton.styleFrom(
                                                            backgroundColor:
                                                                Colors.white,
                                                            side: BorderSide(
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 8.w),
                                                  OutlinedButton(
                                                    onPressed: () {},
                                                    style:
                                                        OutlinedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.white,
                                                          side: BorderSide(
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                    child: Icon(
                                                      Icons.share,
                                                      size: 20.sp,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),

                        SizedBox(height: 10.h),

                        // Bottom container
                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => UploadResume(),
                                ),
                              );
                            },
                            child: Container(
                              height: 250,
                              width: 375.w,
                              padding: EdgeInsets.symmetric(vertical: 40.h),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_circle_outline,
                                    size: 40.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    "Create New CV",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  Text(
                                    "Start building your next portfolio",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Sidebar Item
class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  const _SidebarItem({
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? Colors.blue.shade50 : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18.sp,
              color: selected ? Colors.blue : Colors.grey.shade700,
            ),
            if (!isMobile) ...[
              SizedBox(width: 12.w),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: selected ? Colors.blue : Colors.black87,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// HoverCard Widget
class _HoverCard extends StatefulWidget {
  final Widget child;
  const _HoverCard({required this.child});

  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return MouseRegion(
      onEnter: (_) {
        if (!isMobile) setState(() => _hovered = true);
      },
      onExit: (_) {
        if (!isMobile) setState(() => _hovered = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_hovered ? 0.25 : 0.05),
              blurRadius: _hovered ? 20 : 5,
              spreadRadius: 1,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
}
