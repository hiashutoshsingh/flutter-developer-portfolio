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
  });

  final String company;
  final String title;
  final String url;
  final String start;
  final String end;
  final List<String> points;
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
    required this.url,
  });

  final String title;
  final String description;
  final String url;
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
  static const email = 'hiashutoshkumarsingh@gmail.com';
  static const tagline = 'I build mobile apps.';
  static const intro =
      'I am a Software Developer from India who specialises in building '
      "mobile apps. I'm fluttering right now!";

  static const about = [
    "I'm using Flutter to create mobile apps, and I've completed over ten "
        'mobile and web projects.',
    "I presently work as a Software Engineer at Gojek, and I'm also working "
        'on various side projects to improve my mobile skills.',
    'I enjoy making music beats and travelling SOLO to new places :)',
  ];

  static const techStack = [
    'Flutter',
    'Flutter Web',
    'Android',
    'iOS',
    'Python',
    'React Native',
  ];

  static const inspirationUrl = 'https://brittanychiang.com/';
  static const sourceUrl =
      'https://github.com/hiashutoshsingh/flutter-developer-portfolio';

  /// Newest first.
  static const jobs = [
    Job(
      company: 'Gojek',
      title: 'Software Engineer',
      url: 'https://www.gojek.com/',
      start: 'June 2022',
      end: 'Present',
      points: ['UXE Engineering.'],
    ),
    Job(
      company: 'Innovaccer',
      title: 'Software Development Engineer I',
      url: 'https://innovaccer.com/',
      start: 'March 2020',
      end: 'June 2022',
      points: [
        'Worked on the Chat SDK and built Design System components in '
            'Flutter, used across Innovaccer mobile products and a '
            'Telemedicine application.',
        'Developed and released the CBO app on Android, iOS and the Web, '
            'used by community organisations to manage social risk factors.',
        'Worked with multi-disciplinary teams of engineers, designers and '
            'product managers on a daily basis.',
        'Ran discussions and demos to grow Flutter knowledge in the team and '
            'make existing apps more scalable.',
      ],
    ),
    Job(
      company: 'Zappfresh',
      title: 'Executive Software Developer',
      url: 'https://www.zappfresh.com/',
      start: 'August 2019',
      end: 'Feb 2020',
      points: [
        'Developed the 2.0 version of Zappfresh from the ground up using '
            'Agile processes, with a Tech Lead and a Designer.',
        "Built an inventory app in Flutter used at Zappfresh's many hubs.",
        "Responsible for the design, development, testing and upkeep of "
            "Zappfresh's app.",
      ],
    ),
    Job(
      company: 'DUIT Mobile',
      title: 'Software Engineer Intern',
      url: 'https://www.duit.io/',
      start: 'March 2018',
      end: 'Jan 2019',
      points: [
        'Implemented modules like profile, analytics and Realm, and '
            'connected the app with server APIs.',
        'Conducted and organised startup events and networked with people.',
      ],
    ),
    Job(
      company: 'SAPNE NGO',
      title: 'Android Developer Intern',
      url: 'http://www.sapne.org.in/',
      start: 'Aug 2018',
      end: 'Jan 2019',
      points: [
        'Improved app functionality and logic by writing modular code.',
        'Planned and implemented new modules to attract users.',
      ],
    ),
    Job(
      company: 'Optimus Technology & IT Services',
      title: 'Android Developer Intern',
      url: 'https://www.optimustechnology.com/',
      start: 'June 2017',
      end: 'July 2017',
      points: [
        'Created a prototype of an E-learning app.',
        'Used a local SQLite database to handle offline data.',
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
      title: 'Flutter Animation Examples',
      description: 'Examples of all types of widgets used for animation.',
      url: 'https://github.com/hiashutoshsingh/flutter-animation_examples',
    ),
    OtherProject(
      title: 'FlutterUIChallenge',
      description: 'A collection of Flutter UI screens.',
      url: 'https://github.com/hiashutoshsingh/FlutterUIChallenge',
    ),
    OtherProject(
      title: 'Movie',
      description: 'A Netflix-style app built on a movie API.',
      url: 'https://github.com/hiashutoshsingh/Movie',
    ),
    OtherProject(
      title: 'Bulletin',
      description: 'News app built on the newsapi.org API.',
      url: 'https://github.com/hiashutoshsingh/Bulletin',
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
