// lib/views/widgets/template_design.dart
import 'package:flutter/material.dart';

class TemplateDesigns {
  static Map<String, dynamic> getDesignConfig(int templateId) {
    switch (templateId) {
      case 1:
        return getCard1Design(); // Creative Design
      case 2:
        return getCard2Design(); // Basic Layout
      case 3:
        return getCard3Design(); // Modern Interface
      case 4:
        return getCard4Design(); // Executive Profile
      case 5:
        return getCard5Design(); // Simple Format
      case 6:
        return getCard6Design(); // Professional Simple
      case 7:
        return getCard7Design(); // Modern Simple
      case 8:
        return getCard8Design(); // Modern Professional
      case 9:
        return getCard9Design(); // Blue Professional
      case 11:
        return getCard10Design(); // Clean Professional
      case 12:
        return getCard11Design(); // Creative Dark Theme
      case 13:
      // return getCard12Design(); // Modern Tech
      case 14:
      // return getCard13Design(); // Minimalist Design
      case 15:
      // return getCard14Design(); // Corporate Professional
      case 16:
      // return getCard15Design(); // Green Theme
      case 17:
      // return getCard16Design(); // Colorful Creative
      case 18:
      // return getCard17Design(); // Executive Premium
      case 19:
      // return getCard18Design(); // Tech Focused
      case 20:
      // return getCard19Design(); // Academic CV
      case 21:
      // return getCard20Design(); // Portfolio Resume
      default:
        return getCard1Design(); // Default to Creative Design
    }
  }

  static String getTemplateName(int templateId) {
    switch (templateId) {
      case 1:
        return 'Creative Design';
      case 2:
        return 'Basic Layout';
      case 3:
        return 'Modern Interface';
      case 4:
        return 'Executive Profile';
      case 5:
        return 'Simple Format';
      case 6:
        return 'Professional Simple';
      case 7:
        return 'Modern Simple';
      case 8:
        return 'Modern Professional';
      case 9:
        return 'Blue Professional';
      case 10:
        return 'Clean Professional';
      case 11:
        return 'Creative Dark Theme';
      case 12:
        return 'Modern Tech';
      case 13:
        return 'Minimalist Design';
      case 14:
        return 'Corporate Professional';
      case 15:
        return 'Green Theme';
      case 16:
        return 'Colorful Creative';
      case 17:
        return 'Executive Premium';
      case 18:
        return 'Tech Focused';
      case 19:
        return 'Academic CV';
      case 20:
        return 'Portfolio Resume';
      default:
        return 'Creative Design';
    }
  }

  static String getTemplateTag(int templateId) {
    switch (templateId) {
      case 1:
        return 'Creative';
      case 2:
        return 'Basic';
      case 3:
        return 'Modern';
      case 4:
        return 'Executive';
      case 5:
        return 'Simple';
      case 6:
        return 'Professional';
      case 7:
        return 'Modern';
      case 8:
        return 'Professional';
      case 9:
        return 'Professional';
      case 10:
        return 'Clean';
      case 11:
        return 'Creative';
      case 12:
        return 'Tech';
      case 13:
        return 'Minimalist';
      case 14:
        return 'Corporate';
      case 15:
        return 'Eco';
      case 16:
        return 'Creative';
      case 17:
        return 'Executive';
      case 18:
        return 'Tech';
      case 19:
        return 'Academic';
      case 20:
        return 'Portfolio';
      default:
        return 'Creative';
    }
  }

  Map<String, dynamic> getCardDesigns() {
    return {
      'card1': getCard1Design(),
      'card2': getCard2Design(),
      'card3': getCard3Design(),
      'card4': getCard4Design(),
      'card5': getCard5Design(),
      'card6': getCard6Design(),
      'card7': getCard7Design(),
      'card8': getCard8Design(),
      'card9': getCard9Design(),
      'card10': getCard10Design(),
    };
  }

  static Map<String, dynamic> getCard1Design() {
    return {
      'name': 'Creative Design',
      'tag': 'Creative',
      'sections': {
        'header': {
          'backgroundColor': '#FFFFFF',
          'textColor': '#384c41',
          'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
          'layout': 'split-header',
          'imageSize': 80.0,
          'hasProfileImage': true,
          'imagePosition': 'right',
        },
        'body': {
          'sectionTitleColor': '#384c41',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 10.0,
            'content': 8.0,
            'itemTitle': 8.0,
            'description': 8.0,
          },
          'sectionStyle': 'underline-header',
          'divider': {'color': '#384c41', 'thickness': 1.0, 'height': 0.0},
        },
      },
      'layout': {
        'headerHeight': 0.0,
        'padding': 14.0,
        'showContactInfo': true,
        'skillsColumns': 3,
        'hasProfileImage': true,
        'imagePosition': 'right',
        'sidebarEnabled': false,
        'twoColumnLayout': false,
      },
      'colors': {
        'primary': '#384c41',
        'secondary': '#FFFFFF',
        'accent': '#384c41',
        'sectionBackground': '#FFFFFF',
        'bullet': '#384c41',
      },
    };
  }

  static Map<String, dynamic> getCard2Design() {
    return {
      'name': 'Basic Layout',
      'tag': 'Basic',
      'sections': {
        'header': {
          'backgroundColor': '#B9CDC2',
          'textColor': '#000000',
          'fontSize': {'name': 28.0, 'title': 9.0, 'contact': 8.0},
          'layout': 'centered',
          'imageSize': 0.0,
          'hasProfileImage': false,
          'headerHeight': 150.0,
        },
        'body': {
          'sectionTitleColor': '#384c41',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 10.0,
            'content': 8.0,
            'itemTitle': 9.0,
            'description': 8.0,
          },
          'sectionStyle': 'underline-header',
          'divider': {'color': '#384c41', 'thickness': 1.0, 'height': 0.0},
        },
      },
      'layout': {
        'headerHeight': 150.0,
        'padding': 16.0,
        'showContactInfo': true,
        'skillsColumns': 3,
        'hasProfileImage': false,
        'sidebarEnabled': false,
        'twoColumnLayout': false,
      },
      'colors': {
        'primary': '#384c41',
        'secondary': '#B9CDC2',
        'accent': '#384c41',
        'sectionBackground': '#FFFFFF',
        'bullet': '#384c41',
      },
    };
  }

  static Map<String, dynamic> getCard3Design() {
    return {
      'name': 'Modern Interface',
      'tag': 'Modern',
      'sections': {
        'header': {
          'backgroundColor': '#FFFFFF',
          'textColor': '#1B5E20',
          'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
          'layout': 'left-aligned',
          'imageSize': 0.0,
          'hasProfileImage': false,
        },
        'body': {
          'sectionTitleColor': '#1B5E20',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 10.0,
            'content': 8.0,
            'itemTitle': 8.0,
            'description': 8.0,
          },
          'sectionStyle': 'colored-header',
          'sectionHeaderColor': '#EEEEEE',
          'divider': {'color': '#1B5E20', 'thickness': 1.0, 'height': 20.0},
        },
      },
      'layout': {
        'headerHeight': 0.0,
        'padding': 20.0,
        'showContactInfo': true,
        'skillsColumns': 3,
        'hasProfileImage': false,
        'sidebarEnabled': false,
        'twoColumnLayout': false,
      },
      'colors': {
        'primary': '#1B5E20',
        'secondary': '#FFFFFF',
        'accent': '#1B5E20',
        'sectionBackground': '#EEEEEE',
        'bullet': '#384c41',
      },
    };
  }

  static Map<String, dynamic> getCard4Design() {
    return {
      'name': 'Executive Profile',
      'tag': 'Executive',
      'sections': {
        'header': {
          'backgroundColor': '#495963',
          'textColor': '#FFFFFF',
          'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
          'layout': 'centered-with-image',
          'imageSize': 60.0,
          'hasProfileImage': true,
          'headerHeight': 150.0,
        },
        'body': {
          'sectionTitleColor': '#384c41',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 10.0,
            'content': 8.0,
            'itemTitle': 8.0,
            'description': 8.0,
          },
          'sectionStyle': 'colored-header',
          'sectionHeaderColor': '#EEEEF6',
          'divider': {'color': '#384c41', 'thickness': 1.0, 'height': 20.0},
        },
      },
      'layout': {
        'headerHeight': 150.0,
        'padding': 20.0,
        'showContactInfo': true,
        'skillsColumns': 2,
        'hasProfileImage': true,
        'sidebarEnabled': true,
        'twoColumnLayout': true,
        'leftColumnWidth': 0.5,
      },
      'colors': {
        'primary': '#384c41',
        'secondary': '#495963',
        'accent': '#384c41',
        'sectionBackground': '#EEEEF6',
        'bullet': '#384c41',
      },
    };
  }

  static Map<String, dynamic> getCard5Design() {
    return {
      'name': 'Simple Format',
      'tag': 'Simple',
      'sections': {
        'header': {
          'backgroundColor': '#A52C4A',
          'textColor': '#FFFFFF',
          'fontSize': {'name': 20.0, 'title': 10.0, 'contact': 8.0},
          'layout': 'centered-with-image',
          'imageSize': 50.0,
          'hasProfileImage': true,
          'headerHeight': 150.0,
        },
        'body': {
          'sectionTitleColor': '#A52C4A',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 14.0,
            'content': 8.0,
            'itemTitle': 9.0,
            'description': 8.0,
          },
          'sectionStyle': 'underline-header',
          'divider': {'color': '#A52C4A', 'thickness': 1.0, 'height': 0.0},
        },
      },
      'layout': {
        'headerHeight': 150.0,
        'padding': 16.0,
        'showContactInfo': true,
        'skillsColumns': 3,
        'hasProfileImage': true,
        'sidebarEnabled': false,
        'twoColumnLayout': false,
      },
      'colors': {
        'primary': '#A52C4A',
        'secondary': '#FFFFFF',
        'accent': '#A52C4A',
        'sectionBackground': '#FFFFFF',
        'bullet': '#A52C4A',
      },
    };
  }

  static Map<String, dynamic> getCard6Design() {
    return {
      'name': 'Simple Format',
      'tag': 'Simple',
      'sections': {
        'header': {
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {'name': 24.0, 'title': 10.0, 'contact': 10.0},
          'layout': 'left-aligned',
          'imageSize': 0.0,
          'hasProfileImage': false,
        },
        'body': {
          'sectionTitleColor': '#000000',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 14.0,
            'content': 10.0,
            'itemTitle': 10.0,
            'description': 10.0,
          },
          'sectionStyle': 'underline-header',
          'divider': {'color': '#000000', 'thickness': 2.0, 'height': 0.0},
        },
      },
      'layout': {
        'headerHeight': 0.0,
        'padding': 16.0,
        'showContactInfo': true,
        'skillsColumns': 2,
        'hasProfileImage': false,
        'sidebarEnabled': false,
        'twoColumnLayout': false,
        'contentWidth': 0.7,
      },
      'colors': {
        'primary': '#000000',
        'secondary': '#FFFFFF',
        'accent': '#000000',
        'sectionBackground': '#FFFFFF',
        'bullet': '#000000',
      },
    };
  }

  static Map<String, dynamic> getCard7Design() {
    return {
      'name': 'Professional Black & Gray',
      'tag': 'Professional',
      'sections': {
        'header': {
          'backgroundColor': '#3F3F3F',
          'textColor': '#FFFFFF',
          'fontSize': {'name': 0.0, 'title': 0.0, 'contact': 9.0},
          'layout': 'sidebar-left',
          'imageSize': 80.0,
          'hasProfileImage': true,
          'headerHeight': 90.0,
        },
        'body': {
          'sectionTitleColor': '#9C8B85',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 16.0,
            'content': 9.0,
            'itemTitle': 11.0,
            'description': 10.0,
          },
          'sectionStyle': 'underline-header',
          'divider': {'color': '#9C8B85', 'thickness': 1.5, 'height': 0.0},
        },
        'sidebar': {
          'backgroundColor': '#9C8B85',
          'textColor': '#FFFFFF',
          'fontSize': {'sectionTitle': 14.0, 'content': 9.0},
        },
      },
      'layout': {
        'headerHeight': 90.0,
        'padding': 16.0,
        'showContactInfo': true,
        'skillsColumns': 1,
        'hasProfileImage': true,
        'sidebarEnabled': true,
        'twoColumnLayout': true,
        'sidebarWidth': 140.0,
      },
      'colors': {
        'primary': '#9C8B85',
        'secondary': '#3F3F3F',
        'accent': '#9C8B85',
        'sectionBackground': '#FFFFFF',
        'bullet': '#FFFFFF',
      },
    };
  }

  static Map<String, dynamic> getCard8Design() {
    return {
      'name': 'Modern Professional',
      'tag': 'Modern',
      'sections': {
        'header': {
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {'name': 24.0, 'title': 14.0, 'contact': 10.0},
          'layout': 'left-with-image',
          'imageSize': 100.0,
          'hasProfileImage': true,
        },
        'body': {
          'sectionTitleColor': '#A2383F',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 14.0,
            'content': 10.0,
            'itemTitle': 14.0,
            'description': 10.0,
          },
          'sectionStyle': 'separated-header',
          'divider': {'color': '#A2383F', 'thickness': 1.0, 'height': 0.0},
        },
      },
      'layout': {
        'headerHeight': 0.0,
        'padding': 16.0,
        'showContactInfo': true,
        'skillsColumns': 1,
        'hasProfileImage': true,
        'sidebarEnabled': false,
        'twoColumnLayout': false,
        'headerType': 'two-column-header',
      },
      'colors': {
        'primary': '#A2383F',
        'secondary': '#FFFFFF',
        'accent': '#A2383F',
        'sectionBackground': '#FFFFFF',
        'bullet': '#A2383F',
      },
    };
  }

  static Map<String, dynamic> getCard9Design() {
    return {
      'name': 'Professional Blue Theme',
      'tag': 'Professional',
      'sections': {
        'header': {
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {'name': 20.0, 'title': 10.0, 'contact': 10.0},
          'layout': 'left-with-image',
          'imageSize': 80.0,
          'hasProfileImage': true,
        },
        'body': {
          'sectionTitleColor': '#0D2742',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 16.0,
            'content': 11.0,
            'itemTitle': 10.0,
            'description': 11.0,
          },
          'sectionStyle': 'underline-header',
          'divider': {'color': '#0D2742', 'thickness': 1.5, 'height': 0.0},
        },
        'sidebar': {
          'backgroundColor': '#0D2742',
          'textColor': '#FFFFFF',
          'fontSize': {'sectionTitle': 10.0, 'content': 9.0},
        },
      },
      'layout': {
        'headerHeight': 0.0,
        'padding': 10.0,
        'showContactInfo': true,
        'skillsColumns': 1,
        'hasProfileImage': true,
        'sidebarEnabled': true,
        'twoColumnLayout': true,
        'sidebarWidth': 124.0,
      },
      'colors': {
        'primary': '#0D2742',
        'secondary': '#FFFFFF',
        'accent': '#0D2742',
        'sectionBackground': '#FFFFFF',
        'bullet': '#0D2742',
      },
    };
  }

  static Map<String, dynamic> getCard10Design() {
    return {
      'name': 'Clean Professional',
      'tag': 'Clean',
      'sections': {
        'header': {
          'backgroundColor': '#EFEBF6',
          'textColor': '#000000',
          'fontSize': {'name': 24.0, 'title': 0.0, 'contact': 11.0},
          'layout': 'centered',
          'imageSize': 0.0,
          'hasProfileImage': false,
          'headerHeight': 60.0,
        },
        'body': {
          'sectionTitleColor': '#000000',
          'backgroundColor': '#FFFFFF',
          'textColor': '#000000',
          'fontSize': {
            'sectionTitle': 12.0,
            'content': 10.0,
            'itemTitle': 14.0,
            'description': 10.0,
          },
          'sectionStyle': 'colored-header',
          'sectionHeaderColor': '#EFEBF6',
          'divider': {'color': '#EFEBF6', 'thickness': 1.0, 'height': 0.0},
        },
      },
      'layout': {
        'headerHeight': 60.0,
        'padding': 12.0,
        'showContactInfo': true,
        'skillsColumns': 1,
        'hasProfileImage': false,
        'sidebarEnabled': false,
        'twoColumnLayout': false,
      },
      'colors': {
        'primary': '#EFEBF6',
        'secondary': '#FFFFFF',
        'accent': '#EFEBF6',
        'sectionBackground': '#EFEBF6',
        'bullet': '#000000',
      },
    };
  }
  //   // CARD 1 - CREATIVE DESIGN TEMPLATE
  //   static Map<String, dynamic> getCard1Design() {
  //     return {
  //       'name': 'Creative Design',
  //       'tag': 'Creative',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#FFFFFF',
  //           'textColor': '#384c41',
  //           'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
  //           'layout': 'split-header',
  //           'imageSize': 80.0,
  //           'hasProfileImage': true,
  //           'imagePosition': 'right',
  //         },
  //         'body': {
  //           'sectionTitleColor': '#384c41',
  //           'backgroundColor': '#FFFFFF',
  //           'textColor': '#000000',
  //           'fontSize': {
  //             'sectionTitle': 10.0,
  //             'content': 8.0,
  //             'itemTitle': 8.0,
  //             'description': 8.0,
  //           },
  //           'sectionStyle': 'underline-header',
  //           'divider': {'color': '#384c41', 'thickness': 1.0, 'height': 0.0},
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 0.0,
  //         'padding': 14.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 3,
  //         'hasProfileImage': true,
  //         'imagePosition': 'right',
  //         'sidebarEnabled': false,
  //         'twoColumnLayout': false,
  //       },
  //       'colors': {
  //         'primary': '#384c41',
  //         'secondary': '#FFFFFF',
  //         'accent': '#384c41',
  //         'sectionBackground': '#FFFFFF',
  //         'bullet': '#384c41',
  //       },
  //     };
  //   }

  //   // CARD 2 - BASIC LAYOUT TEMPLATE
  //   static Map<String, dynamic> getCard2Design() {
  //     return {
  //       'name': 'Basic Layout',
  //       'tag': 'Basic',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#B9CDC2',
  //           'textColor': '#000000',
  //           'fontSize': {'name': 28.0, 'title': 9.0, 'contact': 8.0},
  //           'layout': 'center-aligned',
  //           'imageSize': 0.0,
  //           'headerHeight': 150.0,
  //         },
  //         'body': {
  //           'sectionTitleColor': '#384c41',
  //           'backgroundColor': '#FFFFFF',
  //           'textColor': '#000000',
  //           'fontSize': {
  //             'sectionTitle': 10.0,
  //             'content': 8.0,
  //             'itemTitle': 9.0,
  //             'description': 8.0,
  //           },
  //           'sectionStyle': 'underline-header',
  //           'divider': {'color': '#384c41', 'thickness': 1.0, 'height': 0.0},
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 150.0,
  //         'padding': 14.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 3,
  //         'hasProfileImage': false,
  //         'imagePosition': 'none',
  //         'sidebarEnabled': false,
  //         'twoColumnLayout': false,
  //       },
  //       'colors': {
  //         'primary': '#384c41',
  //         'secondary': '#B9CDC2',
  //         'accent': '#384c41',
  //         'sectionBackground': '#FFFFFF',
  //         'bullet': '#384c41',
  //       },
  //     };
  //   }

  //   // CARD 3 - MODERN INTERFACE TEMPLATE
  //   // Design configuration method for Card 3
  //   static Map<String, dynamic> getCard3Design() {
  //     return {
  //       'name': 'Modern Interface',
  //       'tag': 'Modern',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#FFFFFF',
  //           'textColor': '#2E7D32', // Green[800]
  //           'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
  //           'layout': 'left-aligned',
  //           'imageSize': 0.0,
  //           'alignment': 'start',
  //         },
  //         'body': {
  //           'sectionTitleColor': '#2E7D32', // Green[800]
  //           'backgroundColor': '#F5F5F5', // Grey[200]
  //           'textColor': '#000000',
  //           'fontSize': {
  //             'sectionTitle': 10.0,
  //             'content': 8.0,
  //             'itemTitle': 8.0,
  //             'description': 8.0,
  //             'skills': 7.0,
  //           },
  //           'sectionStyle': 'banner-header',
  //           'sectionHeight': 20.0,
  //           'titleAlignment': 'center',
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 0.0,
  //         'padding': 0.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 3,
  //         'hasProfileImage': false,
  //         'imagePosition': 'none',
  //         'sidebarEnabled': false,
  //         'twoColumnLayout': false,
  //         'contentAlignment': 'start',
  //         'spacing': {
  //           'headerBottom': 28.0,
  //           'sectionTop': 20.0,
  //           'contentTop': 12.0,
  //           'itemBottom': 8.0,
  //           'contactLine': 6.0,
  //           'bulletSpacing': 8.0,
  //           'tinySpacing': 3.0,
  //           'minimalSpacing': 1.0,
  //         },
  //       },
  //       'colors': {
  //         'primary': '#2E7D32', // Green[800]
  //         'secondary': '#FFFFFF',
  //         'accent': '#2E7D32',
  //         'sectionBackground': '#F5F5F5', // Grey[200]
  //         'bullet': '#2E7D32', // Green[800] for contact bullets
  //         'skillsBullet': '#384c41', // Different color for skills bullets
  //         'text': '#000000',
  //       },
  //       'typography': {
  //         'name': {
  //           'fontWeight': 'bold',
  //           'textTransform': 'uppercase',
  //           'alignment': 'end',
  //         },
  //         'title': {'fontWeight': 'normal', 'fontStyle': 'italic'},
  //         'contact': {
  //           'fontWeight': 'normal',
  //           'useBullets': true,
  //           'bulletSize': 3.0,
  //         },
  //         'sectionTitle': {'fontWeight': 'bold', 'alignment': 'center'},
  //         'itemTitle': {'fontWeight': 'bold'},
  //         'company': {'fontStyle': 'italic', 'fontWeight': 'normal'},
  //         'experience': {'dateAlignment': 'end', 'layout': 'space-between'},
  //         'education': {'dateAlignment': 'end', 'layout': 'space-between'},
  //         'certifications': {'dateAlignment': 'end', 'layout': 'space-between'},
  //         'description': {'useBulletPoints': true, 'bulletChar': '- '},
  //         'skills': {
  //           'useBullets': true,
  //           'bulletSize': 3.0,
  //           'columnAlignment': 'start',
  //           'itemSpacing': 4.0,
  //         },
  //       },
  //       'features': {
  //         'showObjective': true,
  //         'showExperience': true,
  //         'showEducation': true,
  //         'showSkills': true,
  //         'showProjects': true,
  //         'showCertifications': true,
  //         'useBulletPoints': true,
  //         'splitSkillsIntoColumns': true,
  //         'showContactBullets': true,
  //         'autoUppercaseName': true,
  //         'fallbackTexts': {
  //           'name': 'YOUR NAME',
  //           'title': 'Your Professional Title',
  //           'phone': '+92 XXX XXXXXX',
  //           'email': 'your.email@example.com',
  //           'linkedin': 'LinkedIn/your-profile',
  //           'objective':
  //               'Experienced professional with strong skills in mobile app development and backend integration. Passionate about building scalable, high-quality applications that drive innovation.',
  //         },
  //       },
  //       'content': {
  //         'experience': {
  //           'showCompany': true,
  //           'showDescription': true,
  //           'dateFormat':
  //               'dynamic', // Use dynamic logic instead of string interpolation
  //           'presentText': 'Present',
  //         },
  //         'education': {'showSchool': true, 'dateField': 'graduationDate'},
  //         'certifications': {
  //           'showOrganization': true,
  //           'combineFields': true,
  //           'separator': ', ',
  //         },
  //         'projects': {'showDescription': true, 'titleOnly': false},
  //       },
  //     };
  //   }

  //   ////////////////////////////////////////////////////////////////////////////

  //   static Map<String, dynamic> getCard4Design() {
  //     return {
  //       'name': 'Executive Profile',
  //       'tag': 'Executive',
  //       'sections': {
  //         'header': {
  //           'height': 150.0,
  //           'backgroundColor': '#495963',
  //           'textColor': '#FFFFFF',
  //           'imageSize': 60.0,
  //           'imageBackground': '#FFFFFF',
  //           'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
  //           'layout': 'centered',
  //           'alignment': 'center',
  //         },
  //         'body': {
  //           'backgroundColor': '#eeeef6',
  //           'sectionTitleColor': '#384c41',
  //           'sectionHeight': 20.0,
  //           'textColor': '#000000',
  //           'fontSize': {
  //             'sectionTitle': 10.0,
  //             'content': 8.0,
  //             'itemTitle': 8.0,
  //             'description': 8.0,
  //             'skills': 7.0,
  //           },
  //           'sectionStyle': 'solid-header',
  //           'titleAlignment': 'center',
  //         },
  //       },
  //       'layout': {
  //         'padding': 0.0,
  //         'hasProfileImage': true,
  //         'showContactInfo': true,
  //         'columnSpacing': 20.0,
  //         'skillsColumns': 2,
  //         'imagePosition': 'left',
  //         'sidebarEnabled': false,
  //         'twoColumnLayout': true,
  //         'contentAlignment': 'start',
  //         'spacing': {
  //           'imageTextSpacing': 10.0,
  //           'contactLine': 6.0,
  //           'bulletSpacing': 8.0,
  //           'headerBottom': 20.0,
  //           'sectionTop': 20.0,
  //           'contentTop': 12.0,
  //           'itemBottom': 20.0,
  //           'educationItem': 8.0,
  //           'experienceItem': 12.0,
  //           'minimalSpacing': 1.0,
  //           'smallSpacing': 4.0,
  //           'tinySpacing': 3.0,
  //         },
  //       },
  //       'colors': {
  //         'primary': '#495963',
  //         'secondary': '#FFFFFF',
  //         'accent': '#384c41',
  //         'sectionBackground': '#eeeef6',
  //         'bullet': '#FFFFFF',
  //         'skillsBullet': '#384c41',
  //         'text': '#000000',
  //       },
  //       'typography': {
  //         'name': {
  //           'fontWeight': 'bold',
  //           'textTransform': 'uppercase',
  //           'alignment': 'center',
  //         },
  //         'title': {'fontWeight': 'normal', 'fontStyle': 'normal'},
  //         'contact': {
  //           'fontWeight': 'normal',
  //           'useBullets': true,
  //           'bulletSize': 3.0,
  //         },
  //         'sectionTitle': {'fontWeight': 'bold', 'alignment': 'center'},
  //         'itemTitle': {'fontWeight': 'bold'},
  //         'company': {'fontStyle': 'italic', 'fontWeight': 'normal'},
  //         'experience': {'dateAlignment': 'end', 'layout': 'space-between'},
  //         'education': {'dateAlignment': 'end', 'layout': 'space-between'},
  //         'certifications': {'dateAlignment': 'end', 'layout': 'space-between'},
  //         'description': {'useBulletPoints': true, 'bulletChar': '- '},
  //         'skills': {
  //           'useBullets': true,
  //           'bulletSize': 3.0,
  //           'columnAlignment': 'start',
  //           'itemSpacing': 4.0,
  //         },
  //       },
  //       'features': {
  //         'showObjective': true,
  //         'showExperience': true,
  //         'showEducation': true,
  //         'showSkills': true,
  //         'showProjects': true,
  //         'showCertifications': true,
  //         'showHobbies': true,
  //         'showVolunteer': true,
  //         'duplicateExperiences': true,
  //         'useBulletPoints': true,
  //         'splitSkillsIntoColumns': true,
  //         'showContactBullets': true,
  //         'autoUppercaseName': true,
  //         'fallbackTexts': {
  //           'name': 'ARHAM SARWAR',
  //           'title': 'Senior Flutter Developer (Backend + AI + Deployment)',
  //           'phone': '+92 308 4695012',
  //           'email': 'arhamsarwar786@gmail.com',
  //           'linkedin': 'Linkedin/arham-sarwar-a1b56b176',
  //           'objective':
  //               'Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions. Passionate about building scalable, high-quality applications that drive innovation.',
  //           'hobbies':
  //               'Computer Learning, PhotoEditting, Social Media, BooksReading, Creative writing, Art(Drawing), Meditation, Working out, Spending time in nature, Reading books, Traveling, Photography, Cooking & baking, Blogging / Writing, Public speaking, Gardening, Drawing / Sketching, Playing football (soccer), Playing cricket, Playing chess, Playing guitar / piano, Listening to music, Volunteering / Charity work, Learning new languages, Coding & programming, Gaming (strategic / problem-solving), Hiking & nature walks, Meditation & yoga, Watching documentaries',
  //         },
  //       },
  //       'content': {
  //         'experience': {
  //           'showCompany': true,
  //           'showWebsite': true,
  //           'showDescription': true,
  //           'dateFormat': 'dynamic',
  //           'presentText': 'Present',
  //         },
  //         'education': {'showSchool': true, 'dateField': 'graduationDate'},
  //         'certifications': {
  //           'showOrganization': true,
  //           'showUrl': true,
  //           'combineFields': false,
  //           'separator': ', ',
  //         },
  //         'projects': {'showDescription': true, 'titleOnly': false},
  //         'volunteer': {
  //           'predefined': [
  //             {
  //               'title': 'Tech Mentor & Instructor',
  //               'organization': 'Code for Pakistan',
  //               'points': [
  //                 'Mentored 50+ underprivileged students in web development and programming fundamentals',
  //                 'Helped students build 20+ real-world projects for their portfolios',
  //               ],
  //             },
  //             {
  //               'title': 'Community Outreach Coordinator',
  //               'organization': 'Edhi Foundation',
  //               'points': [
  //                 'Organized community donation drives that collected 15,000+ for flood relief efforts',
  //                 'Coordinated with 100+ volunteers for disaster relief operations across Punjab',
  //               ],
  //             },
  //           ],
  //         },
  //         'projectsData': {
  //           'predefined': [
  //             {
  //               'name': 'Sendsorta',
  //               'description':
  //                   'SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs. It empowers families with tools to manage education, care, and development in an accessible and holistic way.',
  //             },
  //             {
  //               'name': 'Griot Connects',
  //               'description':
  //                   'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while while giving readers instant access to meaningful digital content.',
  //             },
  //             {
  //               'name': 'CircleUp',
  //               'description':
  //                   'The JOBs platform connects students with employment opportunities while enabling employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management.',
  //             },
  //             {
  //               'name': 'OnFekwa',
  //               'description':
  //                   'OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intuitive user experiences. The app is set to launch soon, bringing local discovery to users in France.',
  //             },
  //             {
  //               'name': 'Hikary',
  //               'description':
  //                   'Hikary isa smart vehicle management app that helps users track current, past, and future maintenance schedules. It allows monitoring of vehicle condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smooth functionality and a userfriendly experience.',
  //             },
  //             {
  //               'name': 'Yobbalema',
  //               'description':
  //                   'Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an lonic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.',
  //             },
  //             {
  //               'name': 'Mutaqi Quran App',
  //               'description':
  //                   'Mutaqi Quran App is a digital Quran application serving a large and growing community of users. It provides easy access to the Holy Quran with features that enhance the reading and learning experience. I worked in React Native to manage and handle the core business logic of the mobile app.',
  //             },
  //             {
  //               'name': 'Bissi Player',
  //               'description':
  //                   'Bissi Player is an Africa-based streaming app that allows users to watch movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as the CTO, leading development and overseeing the end-to-end implementation.',
  //             },
  //             {
  //               'name': 'Kamaee',
  //               'description':
  //                   'Kamaee is a local Pakistani online marketplace app, inspired by platforms like Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application.',
  //             },
  //             {
  //               'name': 'WirdBook',
  //               'description':
  //                   'The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili.',
  //             },
  //           ],
  //         },
  //         'skillsData': {
  //           'predefined': [
  //             'Flutter & Dart',
  //             'Firebase Suite',
  //             'Backend Developer',
  //             'State Management',
  //             'DevOps',
  //             'Al&ML Integration',
  //             'Databases',
  //             'Version Control',
  //             'Project Tools',
  //             'Push Notification',
  //             'Data Analysis',
  //             'Digital Experience',
  //             'Digital Marketing',
  //             'ETL',
  //             'Finance',
  //             'Programming',
  //             'Provider | Git',
  //             'Flutter | Dart',
  //             'Canva, YouCut',
  //             'MS-Offices',
  //             'Management',
  //             'installation',
  //             'Software',
  //           ],
  //         },
  //       },
  //     };
  //   }

  //   // CARD 5 - SIMPLE FORMAT TEMPLATE
  //   // Design configuration method for Card 5
  //   static Map<String, dynamic> getCard5Design() {
  //     return {
  //       'name': 'Modern Red Theme',
  //       'tag': 'Modern',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#A52C4A',
  //           'textColor': '#FFFFFF',
  //           'fontSize': {'name': 20.0, 'title': 10.0, 'contact': 8.0},
  //           'layout': 'centered-banner',
  //           'headerHeight': 150.0,
  //         },
  //         'body': {
  //           'sectionTitleColor': '#A52C4A',
  //           'dividerColor': '#A52C4A',
  //           'bulletColor': '#A52C4A',
  //           'fontSize': {
  //             'sectionTitle': 14.0,
  //             'content': 8.0,
  //             'itemTitle': 9.0,
  //             'description': 7.0,
  //           },
  //           'sectionStyle': 'title-divider',
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 150.0,
  //         'padding': 0.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 3,
  //         'hasProfileImage': true,
  //         'imagePosition': 'centered',
  //         'sidebarEnabled': false,
  //         'twoColumnLayout': false,
  //       },
  //       'colors': {
  //         'primary': '#A52C4A',
  //         'secondary': '#FFFFFF',
  //         'accent': '#A52C4A',
  //         'bullet': '#A52C4A',
  //       },
  //     };
  //   }

  //   // CARD 6 - PROFESSIONAL SIMPLE TEMPLATE
  //   static Map<String, dynamic> getCard6Design() {
  //     return {
  //       'name': 'Professional Resume',
  //       'tag': 'Classic',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#FFFFFF',
  //           'textColor': '#000000',
  //           'fontSize': {'name': 30.0, 'title': 12.0, 'contact': 10.0},
  //           'fontWeight': {
  //             'name': 'bold',
  //             'title': 'normal',
  //             'contact': 'normal',
  //           },
  //           'fontFamily': 'Sora',
  //           'layout': 'left-aligned',
  //           'headerHeight': 120.0,
  //         },
  //         'body': {
  //           'sectionTitleColor': '#000000',
  //           'dividerColor': '#000000',
  //           'bulletColor': '#000000',
  //           'fontSize': {
  //             'sectionTitle': 20.0,
  //             'content': 12.0,
  //             'itemTitle': 12.0,
  //             'description': 12.0,
  //             'detail': 10.0,
  //           },
  //           'fontWeight': {'sectionTitle': 'bold', 'content': 'normal'},
  //           'sectionStyle': 'title-divider-content',
  //           'dividerThickness': 2.0,
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 120.0,
  //         'padding': 16.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 1,
  //         'hasProfileImage': false,
  //         'imagePosition': 'none',
  //         'sidebarEnabled': false,
  //         'twoColumnLayout': false,
  //         'contentWidth': 0.70,
  //         'crossAxisAlignment': 'start',
  //       },
  //       'colors': {
  //         'primary': '#000000',
  //         'secondary': '#000000',
  //         'accent': '#000000',
  //         'bullet': '#000000',
  //         'background': '#FFFFFF',
  //       },
  //       'spacing': {
  //         'sectionSpacing': 20.0,
  //         'itemSpacing': 10.0,
  //         'smallSpacing': 5.0,
  //       },
  //       'textStyles': {
  //         'nameStyle': {
  //           'fontSize': 30.0,
  //           'fontWeight': 'bold',
  //           'fontFamily': 'Sora',
  //           'color': '#000000',
  //         },
  //         'titleStyle': {
  //           'fontSize': 12.0,
  //           'fontWeight': 'normal',
  //           'color': '#000000',
  //         },
  //         'contactStyle': {
  //           'fontSize': 10.0,
  //           'fontWeight': 'normal',
  //           'color': '#000000',
  //         },
  //         'sectionTitleStyle': {
  //           'fontSize': 20.0,
  //           'fontWeight': 'bold',
  //           'color': '#000000',
  //         },
  //         'contentStyle': {
  //           'fontSize': 12.0,
  //           'fontWeight': 'normal',
  //           'color': '#000000',
  //         },
  //       },
  //     };
  //   }

  //   // CARD 7 - MODERN SIMPLE TEMPLATE
  //   // Design configuration method for Card 7
  //   static Map<String, dynamic> getCard7Design() {
  //   return {
  //     'name': 'Simple Format',
  //     'tag': 'Simple',
  //     'sections': {
  //       'header': {
  //         'backgroundColor': '#FFFFFF',
  //         'textColor': '#9C8B85',
  //         'fontSize': {'name': 24.0, 'title': 10.0, 'contact': 9.0},
  //         'layout': 'right-panel',
  //         'imageSize': 80.0,
  //       },
  //       'sidebar': {
  //         'backgroundColor': '#9C8B85',
  //         'headerColor': '#3F3F3F',
  //         'textColor': '#FFFFFF',
  //         'fontSize': {'sectionTitle': 14.0, 'content': 9.0},
  //         'width': 140.0,
  //         'sections': ['CONTACT', 'SUMMARY', 'QUALIFICATIONS', 'LANGUAGES'],
  //       },
  //       'body': {
  //         'sectionTitleColor': '#000000',
  //         'dividerColor': '#9C8B85',
  //         'fontSize': {
  //           'sectionTitle': 16.0,
  //           'content': 10.0,
  //           'itemTitle': 11.0,
  //           'description': 10.0,
  //         },
  //         'sectionStyle': 'title-divider',
  //         'sections': ['EDUCATION', 'EXPERIENCE', 'PROJECTS'],
  //       },
  //     },
  //     'layout': {
  //       'headerHeight': 90.0,
  //       'padding': 16.0,
  //       'showContactInfo': true,
  //       'skillsColumns': 1,
  //       'hasProfileImage': true,
  //       'imagePosition': 'sidebar',
  //       'sidebarEnabled': true,
  //       'sidebarWidth': 140.0,
  //       'twoColumnLayout': true,
  //       'imageBorderRadius': 6.0,
  //       'dividerThickness': 1.5,
  //     },
  //     'colors': {
  //       'primary': '#9C8B85',
  //       'secondary': '#FFFFFF',
  //       'accent': '#9C8B85',
  //       'sidebar': '#9C8B85',
  //       'sidebarHeader': '#3F3F3F',
  //       'textPrimary': '#000000',
  //       'textSecondary': '#666666',
  //     },
  //     'fonts': {
  //       'primary': 'Sora',
  //       'weights': {
  //         'bold': FontWeight.bold,
  //         'w600': FontWeight.w600,
  //         'w700': FontWeight.w700,
  //       },
  //     },
  //     'content': {
  //       'contact': {
  //         'email': 'arhamsarwar786@gmail.com',
  //         'phone': '+92 308 4695012',
  //         'linkedin': 'Linkedin/arham-sarwar-a1b56b176',
  //       },
  //       'summary': 'Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions. Passionate about building scalable, high-quality applications.',
  //       'qualifications': [
  //         'Flutter & Dart',
  //         'Cross-Platform Development',
  //         'Firebase Suite',
  //         'Auth',
  //         'Firestore',
  //         'Storage',
  //         'Backend Development',
  //         'Node.js',
  //         'Laravel',
  //         'REST',
  //         'GraphQL',
  //         'State Management',
  //         'Provider',
  //         'Riverpod',
  //         'BLoC',
  //         'DevOps & Deployment',
  //         'CI/CD',
  //         'Docker',
  //         'Kubernetes',
  //       ],
  //       'languages': ['English', 'Urdu'],
  //     },
  //     'styling': {
  //       'lineHeight': 1.3,
  //       'itemSpacing': 8.0,
  //       'sectionSpacing': 20.0,
  //       'bulletStyle': 'dash',
  //       'borderWidth': 2.0,
  //     },
  //   };
  // }
  //   // CARD 8 - MODERN PROFESSIONAL TEMPLATE
  //   // Design configuration method for Card 8
  //   static Map<String, dynamic> getCard8Design() {
  //     return {
  //       'name': 'Modern Professional',
  //       'tag': 'Modern',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#FFFFFF',
  //           'textColor': '#000000',
  //           'fontSize': {'name': 24.0, 'title': 14.0, 'contact': 10.0},
  //           'layout': 'left-aligned-with-image',
  //           'imageSize': 100.0,
  //         },
  //         'body': {
  //           'sectionTitleColor': '#A2383F',
  //           'dividerColor': '#A2383F',
  //           'bulletColor': '#A2383F',
  //           'fontSize': {
  //             'sectionTitle': 14.0,
  //             'content': 10.0,
  //             'itemTitle': 14.0,
  //             'description': 10.0,
  //           },
  //           'sectionStyle': 'left-header',
  //           'headerWidth': 120.0,
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 100.0,
  //         'padding': 16.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 2,
  //         'hasProfileImage': true,
  //         'imagePosition': 'left',
  //         'sidebarEnabled': false,
  //         'twoColumnLayout': true,
  //         'leftColumnWidth': 120.0,
  //       },
  //       'colors': {
  //         'primary': '#A2383F',
  //         'secondary': '#FFFFFF',
  //         'accent': '#A2383F',
  //         'skillBackground': '#A2383F',
  //       },
  //     };
  //   }

  //   // Design configuration method for Card 9
  //   static Map<String, dynamic> getCard9Design() {
  //     return {
  //       'name': 'Professional Blue Theme',
  //       'tag': 'Professional',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#FFFFFF',
  //           'textColor': '#000000',
  //           'fontSize': {'name': 20.0, 'title': 10.0, 'contact': 10.0},
  //           'layout': 'left-aligned-with-image',
  //           'imageSize': 80.0,
  //         },
  //         'sidebar': {
  //           'backgroundColor': '#0D2742',
  //           'textColor': '#FFFFFF',
  //           'fontSize': {'sectionTitle': 10.0, 'content': 9.0},
  //           'width': 124.0,
  //         },
  //         'body': {
  //           'sectionTitleColor': '#0D2742',
  //           'dividerColor': '#0D2742',
  //           'fontSize': {
  //             'sectionTitle': 16.0,
  //             'content': 11.0,
  //             'itemTitle': 10.0,
  //             'description': 11.0,
  //           },
  //           'sectionStyle': 'title-divider',
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 80.0,
  //         'padding': 10.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 3,
  //         'hasProfileImage': true,
  //         'imagePosition': 'left',
  //         'sidebarEnabled': true,
  //         'sidebarWidth': 124.0,
  //       },
  //       'colors': {
  //         'primary': '#0D2742',
  //         'secondary': '#FFFFFF',
  //         'accent': '#0D2742',
  //         'sidebar': '#0D2742',
  //         'skillBackground': '#0D2742',
  //       },
  //     };
  //   }

  //   // CARD 10 - CLEAN PROFESSIONAL TEMPLATE
  //   // Design configuration method
  //   static Map<String, dynamic> getCard10Design() {
  //     return {
  //       'name': 'Clean Professional',
  //       'tag': 'Clean',
  //       'sections': {
  //         'header': {
  //           'backgroundColor': '#EFEBF6',
  //           'textColor': '#000000',
  //           'fontSize': {'name': 24.0, 'title': 11.0, 'contact': 11.0},
  //           'layout': 'centered-banner',
  //         },
  //         'body': {
  //           'sectionTitleColor': '#000000',
  //           'bulletColor': '#000000',
  //           'fontSize': {
  //             'sectionTitle': 18.0,
  //             'content': 12.0,
  //             'itemTitle': 14.0,
  //             'description': 12.0,
  //           },
  //           'sectionStyle': 'banner',
  //         },
  //       },
  //       'layout': {
  //         'headerHeight': 60.0,
  //         'padding': 16.0,
  //         'showContactInfo': true,
  //         'skillsColumns': 2,
  //         'hasProfileImage': false,
  //         'imagePosition': 'none',
  //       },
  //       'colors': {
  //         'primary': '#EFEBF6',
  //         'secondary': '#FFFFFF',
  //         'accent': '#000000',
  //       },
  //     };
  //   }

  // CARD 11 - CREATIVE DARK THEME TEMPLATE
  static Map<String, dynamic> getCard11Design() {
    return {
      'name': 'Creative Dark Theme',
      'tag': 'Creative',
      'sections': {
        'header': {
          'backgroundColor': '#FFFFFF',
          'textColor': '#434A54',
          'fontSize': {'name': 20.0, 'title': 0.0, 'contact': 7.0},
          'layout': 'simple-header',
          'imageSize': 0.0,
          'hasProfileImage': false,
          'imagePosition': 'none',
        },
        'body': {
          'sectionTitleColor': '#434A54',
          'backgroundColor': '#FFFFFF',
          'textColor': '#374151',
          'fontSize': {
            'sectionTitle': 10.0,
            'content': 7.0,
            'itemTitle': 7.0,
            'description': 7.0,
          },
          'sectionStyle': 'divider-header',
          'divider': {'color': '#9CA3AF', 'thickness': 1.0, 'height': 0.0},
        },
      },
      'layout': {
        'headerHeight': 0.0,
        'padding': 20.0,
        'showContactInfo': false,
        'skillsColumns': 1,
        'hasProfileImage': false,
        'imagePosition': 'none',
        'sidebarEnabled': true,
        'sidebarWidth': 30.0,
        'sidebarColor': '#434A54',
        'twoColumnLayout': false,
        'contentWidth': 520.0,
      },
      'colors': {
        'primary': '#434A54',
        'secondary': '#FFFFFF',
        'accent': '#434A54',
        'sectionBackground': '#FFFFFF',
        'bullet': '#374151',
        'textPrimary': '#374151',
        'textSecondary': '#6B7280',
        'divider': '#D1D5DB',
      },
      'typography': {
        'fontFamily': 'OpenSans',
        'nameFontWeight': 'bold',
        'sectionFontWeight': 'bold',
        'contentFontWeight': 'normal',
      },
      'spacing': {
        'sectionSpacing': 15.0,
        'itemSpacing': 5.0,
        'bulletSpacing': 5.0,
        'lineSpacing': 2.0,
      },
      'features': {
        'hasPersonalDetails': true,
        'hasProfileSummary': true,
        'hasWorkExperience': true,
        'hasEducation': true,
        'hasProjects': true,
        'hasSkills': true,
        'hasAwards': true,
        'hasHobbies': true,
        'hasCertifications': true,
        'hasLanguages': true,
        'useBulletPoints': true,
        'showSectionDividers': true,
      },
      'personalDetails': {
        'layout': 'inline',
        'labelSpacing': {
          'Name': 80.0,
          'Address': 72.0,
          'Phone number': 48.0,
          'Email address': 52.0,
          'Driving license': 50.0,
        },
        'labelStyle': 'normal',
        'valueStyle': 'bold',
      },
      'experience': {
        'layout': 'compact',
        'showPeriod': true,
        'showCompany': true,
        'useBulletPoints': true,
        'bulletSize': 3.0,
      },
      'education': {
        'layout': 'compact',
        'showPeriod': true,
        'showInstitution': true,
        'showDetails': true,
      },
      'skills': {
        'layout': 'inline-category',
        'showBullets': true,
        'bulletSize': 3.0,
        'separator': ' - ',
      },
      'projects': {
        'layout': 'compact',
        'showType': true,
        'showDescription': true,
      },
    };
  }

  // Helper method to parse color from hex string
  static Color parseColor(String colorString) {
    try {
      String hexColor = colorString.replaceAll('#', '');
      if (hexColor.length == 6) {
        hexColor = 'FF$hexColor';
      }
      return Color(int.parse(hexColor, radix: 16));
    } catch (e) {
      return Colors.black;
    }
  }

  // Get template color for UI elements
  static Color getTemplateColor(int templateId) {
    final config = getDesignConfig(templateId);
    final primaryColor = config['colors']['primary'] as String;
    return parseColor(primaryColor);
  }

  // Get template description
  static String getTemplateDescription(int templateId) {
    switch (templateId) {
      case 0:
        return 'Land your dream job in creative industries by using this resume template, which will make your application stand out';
      case 1:
        return 'Easily personalize this basic resume layout that can be completed in under ten minutes through our intuitive process';
      case 2:
        return 'It can be hard to stand out from the crowd, but this modern resume sample will take care of this';
      case 3:
        return 'Executive resume sample with a contemporary approach and eye-catching design that makes sure spotted first';
      case 4:
        return 'Simple resume layout for conservative industries, which is a minimalistic upgrade from the traditional resumes';
      case 5:
        return 'Professional and clean layout perfect for corporate environments and formal job applications';
      case 6:
        return 'Modern design with sidebar layout, ideal for showcasing skills and experience in an organized manner';
      case 7:
        return 'Contemporary professional design with red accent theme, perfect for modern job applications';
      case 8:
        return 'Professional layout with blue sidebar, excellent for corporate and tech industry roles';
      case 9:
        return 'Clean and minimalist design with purple accent theme, suitable for all professional fields';
      case 10:
        return 'Elegant two-column layout with professional typography, perfect for academic and research positions';
      case 11:
        return 'Creative design with dark accent sidebar, ideal for developers and tech professionals to showcase technical skills';
      case 12:
        return 'Modern minimalist design with clean lines and ample white space, perfect for design and creative roles';
      case 13:
        return 'Professional corporate template with traditional layout, optimized for ATS systems and formal industries';
      case 14:
        return 'Contemporary design with green accent theme, suitable for environmental and healthcare professionals';
      case 15:
        return 'Bold and creative layout with colorful sections, perfect for marketing and advertising professionals';
      case 16:
        return 'Executive-level template with premium design elements, ideal for senior management and leadership roles';
      case 17:
        return 'Tech-focused resume with modern icons and skill bars, perfect for IT and software development roles';
      case 18:
        return 'Academic CV template with publication sections, optimized for research and educational positions';
      case 19:
        return 'Creative portfolio resume with project showcase, ideal for designers, artists and creative professionals';
      case 20:
        return 'Compact and efficient single-page design, perfect for entry-level positions and career changers';
      default:
        return 'Professional resume template designed to showcase your skills and experience';
    }
  }
}
