import 'package:flutter/material.dart';

class LegacyResumeTemplatePreview extends StatelessWidget {
  final int templateId;

  const LegacyResumeTemplatePreview({super.key, required this.templateId});

  @override
  Widget build(BuildContext context) {
    switch (templateId) {
      case 1:
        return const _LegacyTemplate6Preview();
      case 2:
        return const _LegacyTemplate7Preview();
      case 3:
        return const _LegacyTemplate8Preview();
      case 4:
        return const _LegacyTemplate9Preview();
      case 5:
        return const _LegacyTemplate10Preview();
      default:
        return const _LegacyTemplate6Preview();
    }
  }
}

class _LegacyTemplate6Preview extends StatelessWidget {
  const _LegacyTemplate6Preview();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: [
                          const Text(
                            'Jacqueline Thompson',
                            style: TextStyle(
                              color: Color(0xff8055a2),
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              _MiniDot(),
                              Text(
                                ' +1 5551234567',
                                style: _ResumeTextStyles.info,
                              ),
                              SizedBox(width: 8),
                              _MiniDot(),
                              Text(
                                ' linkedin.com/in/johndoe',
                                style: _ResumeTextStyles.info,
                              ),
                              SizedBox(width: 8),
                              _MiniDot(),
                              Text(
                                ' johndoe@example.com',
                                style: _ResumeTextStyles.info,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _MiniDot(),
                              Text(
                                ' 123 Main Street, Springfield, USA',
                                style: _ResumeTextStyles.info,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const _LegacySectionDivider(color: Color(0xff8055a2)),
                    const Text(
                      'SUMMARY',
                      style: _ResumeTextStyles.purpleSection,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Results-oriented Engineering Executive with a proven track record of optimizing project outcomes. Skilled in strategic project management and team leadership. Seeking a challenging executive role to leverage technical expertise and drive engineering excellence.',
                      style: _ResumeTextStyles.body,
                    ),
                    const _LegacySectionDivider(color: Color(0xff8055a2)),
                    const Text(
                      'WORK EXPERIENCES',
                      style: _ResumeTextStyles.purpleSection,
                    ),
                    const SizedBox(height: 8),
                    ..._template6ExperienceBlocks(),
                    const _LegacySectionDivider(color: Color(0xff8055a2)),
                    const Text(
                      'EDUCATION',
                      style: _ResumeTextStyles.purpleSection,
                    ),
                    const SizedBox(height: 8),
                    ..._template6EducationBlocks(),
                    const _LegacySectionDivider(color: Color(0xff8055a2)),
                    const Text(
                      'ADDITIONAL INFORMATION',
                      style: _ResumeTextStyles.purpleSection,
                    ),
                    const SizedBox(height: 8),
                    _infoRow(
                      ' Skills:',
                      ' Project Management, Structural Analysis, Robotics and Automation, CAD',
                    ),
                    _infoRow(
                      ' Certifications:',
                      ' Project Management, Structural Analysis, Robotics and Automation, CAD',
                    ),

                    _infoRow(
                      ' Hobbies:',
                      ' Project Management, Structural Analysis, Robotics and Automation, CAD',
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Generate PDF'),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _template6ExperienceBlocks() {
    return [
      ..._expBlock(
        'Engineering Executive , Borcelle Technologies',
        'Jan 2023 - Present',
        const [
          'Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
          'Streamlined project workflows, enhancing overall efficiency by 25%.',
          'Led a team in successfully delivering a complex engineering project on time.',
        ],
      ),
      const SizedBox(height: 8),
      ..._expBlock(
        'Engineering Executive , Borcelle Technologies',
        'Jan 2023 - Present',
        const [
          'Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
          'Streamlined project workflows, enhancing overall efficiency by 25%.',
          'Led a team in successfully delivering a complex engineering project on time.',
        ],
      ),
      const SizedBox(height: 8),
      ..._expBlock(
        'Engineering Executive , Borcelle Technologies',
        'Jan 2023 - Present',
        const [
          'Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
          'Streamlined project workflows, enhancing overall efficiency by 25%.',
          'Led a team in successfully delivering a complex engineering project on time.',
        ],
      ),
    ];
  }

  List<Widget> _template6EducationBlocks() {
    return [
      ..._eduBlock(
        'Master of Science in Mechanical Engineering',
        'Sep 2019 - Oct 2020',
        'University of Engineering and Technology',
        const [
          'Specialization in Advanced Manufacturing.',
          'Thesis on "Innovations in Sustainable Engineering Practices".',
        ],
      ),
      const SizedBox(height: 8),
      ..._eduBlock(
        'Master of Science in Mechanical Engineering',
        'Sep 2019 - Oct 2020',
        'University of Engineering and Technology',
        const [
          'Specialization in Advanced Manufacturing.',
          'Thesis on "Innovations in Sustainable Engineering Practices".',
        ],
      ),
      const SizedBox(height: 8),
      ..._eduBlock(
        'Master of Science in Mechanical Engineering',
        'Sep 2019 - Oct 2020',
        'University of Engineering and Technology',
        const [
          'Specialization in Advanced Manufacturing.',
          'Thesis on "Innovations in Sustainable Engineering Practices".',
        ],
      ),
    ];
  }

  List<Widget> _expBlock(String title, String date, List<String> bullets) {
    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(title, style: _ResumeTextStyles.bold8)),
          Text(date, style: _ResumeTextStyles.bold8),
        ],
      ),
      const SizedBox(height: 4),
      ...bullets.map(
        (item) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _MiniDot(),
            const SizedBox(width: 4),
            Expanded(child: Text(item, style: _ResumeTextStyles.body)),
          ],
        ),
      ),
    ];
  }

  List<Widget> _eduBlock(
    String degree,
    String date,
    String school,
    List<String> bullets,
  ) {
    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(degree, style: _ResumeTextStyles.bold8)),
          Text(date, style: _ResumeTextStyles.bold8),
        ],
      ),
      Text(school, style: _ResumeTextStyles.body),
      ...bullets.map(
        (item) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _MiniDot(),
            const SizedBox(width: 4),
            Expanded(child: Text(item, style: _ResumeTextStyles.body)),
          ],
        ),
      ),
    ];
  }

  Widget _infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _MiniDot(),
        const SizedBox(width: 4),
        Text(label, style: _ResumeTextStyles.bold8),
        Expanded(child: Text(value, style: _ResumeTextStyles.body)),
      ],
    );
  }
}

class _LegacyTemplate7Preview extends StatelessWidget {
  const _LegacyTemplate7Preview();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final leftWidth = constraints.maxWidth * 0.55;
        final rightWidth = constraints.maxWidth * 0.25;

        return Container(
          color: Colors.white,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: leftWidth,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Rachelle Beaudry',
                                style: TextStyle(
                                  color: Color(0xff3f63ad),
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Results-oriented Engineering Executive with a proven track record of optimizing project outcomes. Skilled in strategic project management and team leadership. Seeking a challenging executive role to leverage technical expertise and drive engineering excellence.',
                                style: _ResumeTextStyles.smallBody,
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'WORK EXPERIENCES',
                                style: _ResumeTextStyles.blueSection,
                              ),
                              const SizedBox(height: 8),
                              ..._template7ExpBlocks(),
                              const SizedBox(height: 10),
                              const Text(
                                'EDUCATION',
                                style: _ResumeTextStyles.blueSection,
                              ),
                              const SizedBox(height: 8),
                              ..._template7EduBlocks(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        SizedBox(
                          width: rightWidth,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'CONTACT',
                                style: _ResumeTextStyles.blueSection,
                              ),
                              const SizedBox(height: 10),
                              ...const [
                                '123 Anywhere St., Any City',
                                '123-456-7890',
                                'hello@reallygreatsite.com',
                                'www.reallygreatsite.com',
                              ].map(
                                (item) => Padding(
                                  padding: EdgeInsets.only(bottom: 3),
                                  child: Text(
                                    item,
                                    style: _ResumeTextStyles.smallBody,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 26),
                              _sidebarCategory(
                                'SKILLS',
                                'Technical Skills',
                                const [
                                  'Budgeting',
                                  'Risk Management',
                                  'Risk Management',
                                  'Invoicing System',
                                  'Taxation',
                                ],
                              ),
                              _sidebarCategory('', 'TOOLS', const [
                                'Accounting Software',
                                'Finance Software',
                                'Data Tools',
                                'Invoicing Tools',
                              ]),
                              _sidebarCategory('', 'LANGUAGES', const [
                                'English (Fluent)',
                                'Malay (Fluent)',
                                'Mandarin (Proficient)',
                              ]),

                              _sidebarCategory('CERTIFICATIONS', '', const [
                                'Certified Financial',
                                'Accounting & Finance',
                              ]),
                              _sidebarCategory('HOBBIES', '', const [
                                'Reading',
                                'Travel',
                                'Photography',
                              ]),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _template7ExpBlocks() {
    return [
      ..._expBlock(
        'Engineering Executive , Borcelle Technologies',
        'Jan 2023 - Present',
        const [
          '* Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
          '* Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
        ],
      ),
      const SizedBox(height: 4),
      ..._expBlock(
        'Engineering Executive , Borcelle Technologies',
        'Jan 2023 - Present',
        const [
          '* Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
          '* Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
        ],
      ),
      const SizedBox(height: 4),
      ..._expBlock(
        'Engineering Executive , Borcelle Technologies',
        'Jan 2023 - Present',
        const [
          '* Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
          '* Implemented cost-effective solutions, resulting in a 20% reduction in project expenses.',
        ],
      ),
    ];
  }

  List<Widget> _template7EduBlocks() {
    return [
      ..._eduBlock(
        'Master of Science in Mechanical Engineering',
        'Sep 2019 - Oct 2020',
        'University of Engineering and Technology',
        const [
          'Specialization in Advanced Manufacturing.',
          'Thesis on "Innovations in Sustainable Engineering Practices".',
        ],
      ),
      const SizedBox(height: 8),
      ..._eduBlock(
        'Master of Science in Mechanical Engineering',
        'Sep 2019 - Oct 2020',
        'University of Engineering and Technology',
        const [
          'Specialization in Advanced Manufacturing.',
          'Thesis on "Innovations in Sustainable Engineering Practices".',
        ],
      ),
    ];
  }

  List<Widget> _expBlock(String title, String date, List<String> bullets) {
    return [
      Text(title, style: _ResumeTextStyles.blueBold7),
      Text(date, style: _ResumeTextStyles.smallBody),
      ...bullets.map((item) => Text(item, style: _ResumeTextStyles.smallBody)),
    ];
  }

  List<Widget> _eduBlock(
    String degree,
    String date,
    String school,
    List<String> bullets,
  ) {
    return [
      Text(degree, style: _ResumeTextStyles.blueBold7),
      Text(date, style: _ResumeTextStyles.smallBody),
      Text(school, style: _ResumeTextStyles.smallBody),
      ...bullets.map(
        (item) => Row(
          children: [
            const _MiniDot(),
            const SizedBox(width: 4),
            Expanded(child: Text(item, style: _ResumeTextStyles.smallBody)),
          ],
        ),
      ),
    ];
  }

  Widget _template7InfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _MiniDot(),
        const SizedBox(width: 4),
        Text(label, style: _ResumeTextStyles.smallBody),
        Expanded(child: Text(value, style: _ResumeTextStyles.smallBody)),
      ],
    );
  }

  Widget _sidebarCategory(String title, String subtitle, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Text(title, style: _ResumeTextStyles.blueSection),
          if (title.isNotEmpty) const SizedBox(height: 10),
          if (subtitle.isNotEmpty)
            Text(subtitle, style: _ResumeTextStyles.subTitle),
          if (subtitle.isNotEmpty) const SizedBox(height: 4),
          ...items.map(
            (item) => Row(
              children: [
                const _MiniDot(),
                const SizedBox(width: 4),
                Expanded(child: Text(item, style: _ResumeTextStyles.sideBody)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegacyTemplate8Preview extends StatelessWidget {
  const _LegacyTemplate8Preview();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final leftWidth = constraints.maxWidth * 0.46;
        final rightWidth = constraints.maxWidth * 0.34;

        return Container(
          color: Colors.white,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: Column(
                            children: [
                              Text(
                                'CONNOR HAMILTION',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Real Estate Agent',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                '123-456-7890  |  hello@reallygreatsite.com  |  reallygreatsite.com',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Divider(
                          color: Color(0xffc3c1c0),
                          thickness: 1,
                          height: 0,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'PROFILE',
                          style: _ResumeTextStyles.blackSection,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'I am an experienced Real Estate Agent with a passion for helping clients find their dream homes. I have extensive experience in the industry, including more than 5 years working as a real estate agent. I am knowledgeable about the latest market trends and understand the nuances of the real estate market. I pride myself on my ability to negotiate the best deals for my clients and to navigate complex real estate agreements.',
                          style: _ResumeTextStyles.smallBody,
                        ),
                        const SizedBox(height: 8),
                        const Divider(
                          color: Color(0xffc3c1c0),
                          thickness: 1,
                          height: 0,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'WORK EXPERIENCES',
                          style: _ResumeTextStyles.blackSection,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Real Estate Agent',
                          style: _ResumeTextStyles.body,
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Really Great Company',
                          style: _ResumeTextStyles.bold8,
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'June 2015 - Present',
                          style: _ResumeTextStyles.body,
                        ),
                        const SizedBox(height: 6),
                        ...const [
                          'Negotiate contracts and complex real estate transactions',
                          'Utilize social media platforms to market properties',
                          'Develop marketing campaigns for properties',
                          'Research and monitor the local real estate market',
                          'Update and maintain client files',
                          'Provide excellent customer service to clients',
                        ].map(
                          (item) => Row(
                            children: [
                              _MiniDot(),
                              SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  item,
                                  style: _ResumeTextStyles.smallBody,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Divider(
                          color: Color(0xffc3c1c0),
                          thickness: 1,
                          height: 0,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: leftWidth,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'EDUCATION',
                                    style: _ResumeTextStyles.blackSection,
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'University',
                                    style: _ResumeTextStyles.bold8,
                                  ),
                                  const SizedBox(height: 3),
                                  const Text(
                                    '2010 - 2014',
                                    style: _ResumeTextStyles.body,
                                  ),
                                  const SizedBox(height: 3),
                                  const Text(
                                    'B.A. in Business Administration',
                                    style: _ResumeTextStyles.body,
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'CERTIFICATIONS',
                                    style: _ResumeTextStyles.blackSection,
                                  ),
                                  const SizedBox(height: 4),
                                  ...const [
                                    'Provide excellent customer service to clients',
                                    'Provide excellent customer service to clients',
                                    'Provide excellent customer service to clients',
                                  ].map(
                                    (item) => Row(
                                      children: [
                                        _MiniDot(),
                                        SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            item,
                                            style: _ResumeTextStyles.smallBody,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'ADDITIONAL INFORMATION',
                                    style: _ResumeTextStyles.blackSection,
                                  ),
                                  const SizedBox(height: 6),
                                  ...const [
                                    [
                                      ' Technical Skills:',
                                      ' Project Management',
                                    ],
                                    [' Certifications:', ' Project Management'],
                                    [
                                      ' Awards/Activities:',
                                      ' Structural Analysis',
                                    ],
                                    [
                                      ' Technical Skills:',
                                      ' Structural Analysis',
                                    ],
                                  ].map(
                                    (pair) => Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        _MiniDot(),
                                        SizedBox(width: 4),
                                        Text(
                                          pair[0],
                                          style: _ResumeTextStyles.smallBody,
                                        ),
                                        Expanded(
                                          child: Text(
                                            pair[1],
                                            style: _ResumeTextStyles.smallBody,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: constraints.maxWidth * 0.08),
                            SizedBox(
                              width: rightWidth,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 10),
                                  const Text(
                                    'SKILLS',
                                    style: _ResumeTextStyles.blackSection,
                                  ),
                                  const SizedBox(height: 6),
                                  _template8Group('TECHNICAL SKILLS', const [
                                    'Budgeting',
                                    'Risk Management',
                                    'Risk Management',
                                    'Invoicing System',
                                    'Taxation',
                                  ]),
                                  const SizedBox(height: 10),
                                  _template8Group('TOOLS', const [
                                    'Accounting Software',
                                    'Finance Software',
                                    'Data Tools',
                                    'Invoicing Tools',
                                  ]),
                                  const SizedBox(height: 10),
                                  _template8Group('LANGUAGES', const [
                                    'English (Fluent)',
                                    'Malay (Fluent)',
                                    'Mandarin (Proficient)',
                                  ]),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Generate PDF'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _template8Group(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: _ResumeTextStyles.subTitle),
        const SizedBox(height: 4),
        ...items.map(
          (item) => Row(
            children: [
              const _MiniDot(),
              const SizedBox(width: 4),
              Expanded(child: Text(item, style: _ResumeTextStyles.sideBody)),
            ],
          ),
        ),
      ],
    );
  }
}

class _LegacyTemplate9Preview extends StatelessWidget {
  const _LegacyTemplate9Preview();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final leftWidth = constraints.maxWidth * 0.44;
        final rightWidth = constraints.maxWidth * 0.32;

        return Container(
          color: Colors.white,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: Column(
                            children: [
                              Text(
                                'Sebastian Bennett',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Professional Accountant',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                '123-456-7890       |       hello@reallygreatsite.com       |       reallygreatsite.com',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Divider(
                          color: Color(0xffc3c1c0),
                          thickness: 1,
                          height: 0,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'ABOUT ME',
                          style: _ResumeTextStyles.blackSection12,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                          style: _ResumeTextStyles.body,
                        ),
                        const SizedBox(height: 8),
                        const Divider(
                          color: Color(0xffc3c1c0),
                          thickness: 1,
                          height: 0,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'WORK EXPERIENCES',
                          style: _ResumeTextStyles.blackSection12,
                        ),
                        const SizedBox(height: 8),
                        ..._entryBlock(
                          'Salford & Co. | 2033 - 2035',
                          'Senior Accountant',
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        ),
                        const SizedBox(height: 8),
                        ..._entryBlock(
                          'Salford & Co. | 2033 - 2035',
                          'Senior Accountant',
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        ),
                        const SizedBox(height: 8),
                        const Divider(
                          color: Color(0xffc3c1c0),
                          thickness: 1,
                          height: 0,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: leftWidth,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'EDUCATION',
                                    style: _ResumeTextStyles.blackSection12,
                                  ),
                                  const SizedBox(height: 8),
                                  ..._entryBlock(
                                    'Salford & Co. | 2033 - 2035',
                                    'Senior Accountant',
                                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                                  ),
                                  const SizedBox(height: 8),
                                  ..._entryBlock(
                                    'Salford & Co. | 2033 - 2035',
                                    'Senior Accountant',
                                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: constraints.maxWidth * 0.08),
                            SizedBox(
                              width: rightWidth,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Skills',
                                    style: _ResumeTextStyles.blackSection12,
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Technical Skills',
                                    style: _ResumeTextStyles.subTitle,
                                  ),
                                  ...const [
                                    'Budgeting',
                                    'Risk Management',
                                    'Invoicing System',
                                  ].map(
                                    (item) => Row(
                                      children: [
                                        _MiniDot(),
                                        SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            item,
                                            style: _ResumeTextStyles.sideBody,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Generate PDF'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static List<Widget> _entryBlock(String header, String title, String body) {
    return [
      Text(header, style: _ResumeTextStyles.body),
      Text(title, style: _ResumeTextStyles.bold8),
      Text(body, style: _ResumeTextStyles.body),
    ];
  }
}

class _LegacyTemplate10Preview extends StatelessWidget {
  const _LegacyTemplate10Preview();

  static const _accent = Color(0xffba4b2f);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final leftWidth = constraints.maxWidth * 0.44;
        final rightWidth = constraints.maxWidth * 0.32;

        return Container(
          color: Colors.white,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Zola Bekker',
                                  style: TextStyle(
                                    color: _accent,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Marketing Strategist',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: constraints.maxWidth * 0.34,
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Contact',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  _LegacyContactRow('Phone: ', '+123-456-7890'),
                                  _LegacyContactRow(
                                    'Email: ',
                                    'hello@reallygreatsite.com',
                                  ),
                                  _LegacyContactRow(
                                    'Address: ',
                                    '123 Anywhere St., Any City, ST 12345',
                                  ),
                                  _LegacyContactRow(
                                    'LinkedIn: ',
                                    'www.reallygreatsite.com',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Professional Summary',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Divider(color: _accent, thickness: 1, height: 0),
                        const SizedBox(height: 8),
                        const Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                          style: _ResumeTextStyles.smallBody,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'WORK EXPERIENCES',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Divider(color: _accent, thickness: 1, height: 0),
                        const SizedBox(height: 8),
                        ..._entryBlock(
                          'Salford & Co. | 2033 - 2035',
                          'Senior Accountant',
                          '* Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        ),
                        const SizedBox(height: 8),
                        ..._entryBlock(
                          'Salford & Co. | 2033 - 2035',
                          'Senior Accountant',
                          '* Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        ),
                        const SizedBox(height: 8),
                        ..._entryBlock(
                          'Salford & Co. | 2033 - 2035',
                          'Senior Accountant',
                          '* Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Academic History',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Divider(color: _accent, thickness: 1, height: 0),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: leftWidth,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ..._entryBlock(
                                    'Salford & Co. | 2033 - 2035',
                                    'Senior Accountant',
                                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.',
                                  ),
                                  const SizedBox(height: 8),
                                  ..._entryBlock(
                                    'Salford & Co. | 2033 - 2035',
                                    'Senior Accountant',
                                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.',
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: constraints.maxWidth * 0.08),
                            SizedBox(
                              width: rightWidth,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'SKILLS',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 10,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Divider(
                                    color: _accent,
                                    thickness: 1,
                                    height: 0,
                                  ),
                                  const SizedBox(height: 6),
                                  _template10Group('Technical Skills', const [
                                    'Budgeting',
                                    'Risk Management',
                                    'Risk Management',
                                    'Invoicing System',
                                    'Taxation',
                                  ]),
                                  const SizedBox(height: 8),
                                  _template10Group('Tools', const [
                                    'Accounting Software',
                                    'Finance Software',
                                    'Data Tools',
                                    'Invoicing Tools',
                                  ]),
                                  const SizedBox(height: 8),
                                  _template10Group('Languages', const [
                                    'English (Fluent)',
                                    'Malay (Fluent)',
                                    'Mandarin (Proficient)',
                                  ]),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Generate PDF'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static List<Widget> _entryBlock(String company, String title, String body) {
    return [
      Text(company, style: _ResumeTextStyles.bold8),
      Text(title, style: _ResumeTextStyles.body),
      const SizedBox(height: 4),
      Text(body, style: _ResumeTextStyles.smallBody),
    ];
  }

  Widget _template10Group(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: _ResumeTextStyles.subTitle),
        const SizedBox(height: 4),
        ...items.map(
          (item) => Row(
            children: [
              const _MiniDot(),
              const SizedBox(width: 4),
              Expanded(child: Text(item, style: _ResumeTextStyles.sideBody)),
            ],
          ),
        ),
      ],
    );
  }
}

class _LegacyContactRow extends StatelessWidget {
  final String label;
  final String value;

  const _LegacyContactRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 7,
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: Colors.black, fontSize: 7),
          ),
        ),
      ],
    );
  }
}

class _LegacySectionDivider extends StatelessWidget {
  final Color color;

  const _LegacySectionDivider({required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Divider(color: color, thickness: 1, height: 0),
    );
  }
}

class _MiniDot extends StatelessWidget {
  const _MiniDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3,
      height: 3,
      margin: const EdgeInsets.only(top: 4),
      decoration: const BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _ResumeTextStyles {
  static const info = TextStyle(
    color: Colors.black,
    fontSize: 8,
    fontWeight: FontWeight.normal,
  );

  static const body = TextStyle(
    color: Colors.black,
    fontSize: 8,
    fontWeight: FontWeight.normal,
  );

  static const smallBody = TextStyle(
    color: Colors.black,
    fontSize: 7,
    fontWeight: FontWeight.normal,
    height: 1.35,
  );

  static const sideBody = TextStyle(
    color: Colors.black,
    fontSize: 8,
    fontWeight: FontWeight.normal,
  );

  static const bold8 = TextStyle(
    color: Colors.black,
    fontSize: 8,
    fontWeight: FontWeight.bold,
  );

  static const blueBold7 = TextStyle(
    color: Colors.black,
    fontSize: 7,
    fontWeight: FontWeight.bold,
  );

  static const purpleSection = TextStyle(
    color: Color(0xff8055a2),
    fontSize: 10,
    fontWeight: FontWeight.bold,
  );

  static const blueSection = TextStyle(
    color: Color(0xff3f63ad),
    fontSize: 10,
    fontWeight: FontWeight.bold,
  );

  static const blackSection = TextStyle(
    color: Colors.black,
    fontSize: 10,
    fontWeight: FontWeight.bold,
  );

  static const blackSection12 = TextStyle(
    color: Colors.black,
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );

  static const subTitle = TextStyle(
    fontSize: 7,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
}
