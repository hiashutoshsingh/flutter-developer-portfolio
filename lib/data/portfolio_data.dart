/// All site content lives here, so updating the portfolio (new job, new
/// project) is a data change only.
library;

class Job {
  const Job({
    required this.company,
    required this.title,
    required this.url,
    required this.start,
    required this.end,
    required this.points,
    this.location,
  });

  final String company;
  final String title;
  final String url;
  final String start;
  final String end;
  final List<String> points;
  final String? location;
}

class FeaturedProject {
  const FeaturedProject({
    required this.title,
    required this.description,
    required this.screenshots,
    this.playStoreUrl,
    this.landscape = false,
  });

  final String title;
  final String description;
  final List<String> screenshots;
  final String? playStoreUrl;

  /// Screenshots are wide (dashboard) instead of phone-shaped.
  final bool landscape;
}

class OtherProject {
  const OtherProject({
    required this.title,
    required this.description,
    this.url,
    this.tech = const [],
  });

  final String title;
  final String description;

  /// Optional: cards without a link are shown but not clickable.
  final String? url;
  final List<String> tech;
}

class SocialLink {
  const SocialLink({
    required this.name,
    required this.icon,
    required this.url,
  });

  final String name;

  /// Asset path of the svg icon.
  final String icon;
  final String url;
}

abstract final class PortfolioData {
  static const name = 'Ashutosh Singh';
  static const shortName = 'Ashutosh';
  static const email = 'ashutoshsingh.0207@gmail.com';
  static const role = 'Mobile Engineer — iOS · Flutter · Android';
  static const location = 'Bengaluru, India';
  static const tagline = 'I build mobile apps.';
  static const intro =
      'Mobile engineer with 7 years of building iOS, Android and Flutter '
      'apps in fintech, trading, food delivery and healthcare. Right now I '
      'work on mutual funds at Sahi.';

  static const about = [
    'I write clean, test-driven code and own features end to end, from '
        'design systems and SDKs to backend-driven flows.',
    'I am a Software Engineer at Sahi, where I build trading and mutual '
        'fund features in Flutter. Before that I spent close to four years '
        'at Gojek on iOS, chat infrastructure and the Flutter chat SDK.',
    'Outside work I build side projects in Go and Rust, mentor engineers, '
        'and have won hackathons like Hack on Hills and E-Summit Kanpur.',
  ];

  static const techStack = [
    'Swift & SwiftUI',
    'Flutter & Dart',
    'Kotlin & Compose',
    'UIKit & Combine',
    'Go',
    'Rust',
    'BLoC & Riverpod',
    'CI/CD & Fastlane',
  ];

  static const inspirationUrl = 'https://brittanychiang.com/';
  static const sourceUrl =
      'https://github.com/hiashutoshsingh/flutter-developer-portfolio';

  /// Newest first.
  static const jobs = [
    Job(
      company: 'Sahi',
      title: 'Software Engineer',
      url: 'https://www.sahi.com/',
      location: 'Bengaluru',
      start: 'Feb 2026',
      end: 'Present',
      points: [
        'Working on mutual funds at Sahi.',
        'Built options and commodities trading tools (Strategy Builder, '
            'Expiry Calendar, P&L Calendar, Commodity widgets) in Flutter for '
            'mobile and desktop, used by 2 lakh traders daily.',
        'Redesigned PAN and Account Aggregator onboarding, removing an OTP '
            'step and raising KYC completion by 7%.',
        'Moved the funds flow to backend control and added insufficient-funds '
            'nudges, cutting failed orders by 16%.',
        'Ran 10+ A/B experiments end to end; removed 3K+ lines of dead code '
            'and fixed stability bugs in scalper, watchlist and scanners.',
      ],
    ),
    Job(
      company: 'Gojek',
      title: 'Software Engineer II',
      url: 'https://www.gojek.com/',
      location: 'Bengaluru',
      start: 'Jun 2022',
      end: 'Feb 2026',
      points: [
        'Built an Instagram Stories-style Snippets feature on iOS (video, GIF, '
            'image), raising open rate 132% and food orders ~1%.',
        'Led iOS chat infrastructure optimisation, improving memory use, '
            r'saving $5,000/month and cutting call drops to 5%.',
        'Designed the iOS chat API migration with security hardening, '
            'lowering attack rates to ~7%.',
        'Architected the Flutter chat SDK for web and mobile, replacing a '
            'separate web SDK; it powers chat in the food and ride apps.',
        'Shipped an end-to-end Live Activity in SwiftUI for real-time food '
            'order tracking, driven by APNs push notifications.',
        'Wrote unit (XCTest) and UI tests following test-driven practices, '
            'and reviewed code for the iOS team.',
        'Maintained the Asphalt Flutter design system and its codegen '
            'pipeline, reaching 100% adoption at GoPay; mentored iOS hires.',
      ],
    ),
    Job(
      company: 'Innovaccer',
      title: 'Software Development Engineer 1',
      url: 'https://innovaccer.com/',
      location: 'Noida',
      start: 'Mar 2020',
      end: 'Jun 2022',
      points: [
        'Built a Telemedicine app used by 1,000+ B2B users and the Incare '
            'app, which onboarded 15 healthcare customers at launch.',
        'Grew the Flutter design system and Chat SDK used across Android and '
            'iOS apps; published 10+ reusable Flutter packages.',
        'Automated mobile and web build sharing with CI/CD pipelines on '
            'Jenkins, GitLab CI and Fastlane.',
      ],
    ),
    Job(
      company: 'Zappfresh',
      title: 'Executive Android Developer',
      url: 'https://www.zappfresh.com/',
      location: 'Gurgaon',
      start: 'Aug 2019',
      end: 'Feb 2020',
      points: [
        'Co-built the Zappfresh Android app 2.0 from scratch, now handling '
            '5,000 daily orders.',
        'Built a Flutter inventory app for storage hubs.',
      ],
    ),
  ];

  static const featuredProjects = [
    FeaturedProject(
      title: 'Janhit',
      description: 'Janhit app provides you information about Covid-19.',
      screenshots: [
        'asset/janhit_1.png',
        'asset/janhit_2.png',
        'asset/janhit_4.png',
        'asset/janhit_5.png',
        'asset/janhit_6.png',
      ],
    ),
    FeaturedProject(
      title: 'YourSkool',
      description:
          'YourSkool gives children aged 5-12 a platform to practise English.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=co.yourskool',
      screenshots: [
        'asset/y1.png',
        'asset/y2.png',
        'asset/y3.png',
        'asset/y4.png',
        'asset/y5.png',
        'asset/y6.png',
        'asset/y7.png',
        'asset/y8.png',
      ],
    ),
    FeaturedProject(
      title: 'Intellect',
      description: 'Intellect provides a platform to prepare for UPSC.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.intellectias.gradeupProto',
      screenshots: [
        'asset/intellect_1.png',
        'asset/intellect_2.png',
        'asset/intellect_3.png',
        'asset/intellect_4.png',
        'asset/intellect_5.png',
      ],
    ),
    FeaturedProject(
      title: 'Intellect Dashboard',
      description:
          'Dashboard to manage courses, videos, tests and materials for the '
          'Intellect app.',
      landscape: true,
      screenshots: [
        'asset/intellect_d_1.png',
        'asset/intellect_d_2.png',
        'asset/intellect_d_3.png',
      ],
    ),
    FeaturedProject(
      title: 'Batuni',
      description:
          'Batuni connects you to other users in topic-based anonymous audio '
          'chats.',
      playStoreUrl: 'https://play.google.com/store/apps/details?id=app.batuni',
      screenshots: ['asset/batuni_1.png', 'asset/batuni_2.png'],
    ),
    FeaturedProject(
      title: 'Duit',
      description:
          'Duit lets you share your contact information with anyone to expand '
          'your reach.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=io.duit.ecards',
      screenshots: [
        'asset/duit_1.png',
        'asset/duit_2.png',
        'asset/duit_3.png',
        'asset/duit_4.png',
        'asset/duit_5.png',
      ],
    ),
  ];

  static const otherProjects = [
    OtherProject(
      title: 'AQI Monitor',
      description: 'Go REST service that pulls and caches air-quality data, '
          'served to a Flutter client.',
      tech: ['Go', 'Flutter'],
    ),
    OtherProject(
      title: 'MDS',
      description: 'Rust CLI that generates design-system tokens and theme '
          'code for mobile apps.',
      tech: ['Rust'],
    ),
    OtherProject(
      title: 'Whitecodel Reels',
      description: 'Open-source short-video reels package for Flutter.',
      url: 'https://github.com/whitecodel/whitecodel_reels',
      tech: ['Flutter'],
    ),
    OtherProject(
      title: 'SheHeroes & Sapne NGO',
      description: 'Flutter apps built for social-impact groups.',
      tech: ['Flutter'],
    ),
    OtherProject(
      title: 'Flutter Animation Examples',
      description: 'Examples of all types of widgets used for animation.',
      url: 'https://github.com/hiashutoshsingh/flutter-animation_examples',
      tech: ['Flutter'],
    ),
    OtherProject(
      title: 'FlutterUIChallenge',
      description: 'A collection of Flutter UI screens.',
      url: 'https://github.com/hiashutoshsingh/FlutterUIChallenge',
      tech: ['Flutter'],
    ),
  ];

  static const socials = [
    SocialLink(
      name: 'GitHub',
      icon: 'asset/github.svg',
      url: 'https://github.com/hiashutoshsingh/',
    ),
    SocialLink(
      name: 'Medium',
      icon: 'asset/medium.svg',
      url: 'https://medium.com/@hiashutoshsingh',
    ),
    SocialLink(
      name: 'Stack Overflow',
      icon: 'asset/stackoverflow.svg',
      url: 'https://stackoverflow.com/users/6875249/hiashutoshsingh',
    ),
    SocialLink(
      name: 'LinkedIn',
      icon: 'asset/linkedin.svg',
      url: 'https://www.linkedin.com/in/hiashutoshsingh/',
    ),
    SocialLink(
      name: 'Twitter',
      icon: 'asset/twitter.svg',
      url: 'https://twitter.com/hiashutoshsingh/',
    ),
    SocialLink(
      name: 'Instagram',
      icon: 'asset/instagram.svg',
      url: 'https://www.instagram.com/hiashutoshsingh/',
    ),
    SocialLink(
      name: 'Facebook',
      icon: 'asset/facebook.svg',
      url: 'https://www.facebook.com/hiashutoshsingh/',
    ),
  ];
}
