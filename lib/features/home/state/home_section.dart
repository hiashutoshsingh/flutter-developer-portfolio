/// Sections reachable from the navigation, in page order. Nav links,
/// section headings and scroll targets all read from here.
enum HomeSection {
  about('01.', 'About', 'About Me'),
  experience('02.', 'Experience', "Where I've Worked"),
  work('03.', 'Work', "Some Things I've Built"),
  contact('04.', 'Contact', "What's Next?");

  const HomeSection(this.number, this.navLabel, this.heading);

  final String number;
  final String navLabel;
  final String heading;
}
