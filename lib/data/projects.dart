import '../models/project.dart';

/// The shelf. Add one entry and the shelf grows by one sleeve; drop the image
/// and the sleeve turns into a typographic cover on its own. The downloads
/// section is built from this same list, so a project with an apkUrl gets a
/// row there and one without does not.
const List<Project> kProjects = <Project>[
  Project(
    title: 'Kora Byte',
    blurb:
        'Football news and fixtures with push alerts. Scraped feeds, offline cache, 500+ users on Android.',
    chips: <String>['500+ users', 'Flutter', 'Bloc', 'Firebase'],
    image: 'assets/images/korabytePoster.png',
    codeUrl: 'https://github.com/Aly-exe/Kora_Byte',
    apkUrl: 'https://www.mediafire.com/file/qmk9aq2k0vln036/KoraByte.apk/file',
    apkSize: '18.96 MB',
    apkUploaded: '28 Jun 2026',
    icon: 'assets/icons/korabyte_icon.png',
  ),
  Project(
    title: 'NBE Note',
    blurb:
        'An app I built for a team at work. It stays private, so there is no screenshot and no download.',
    chips: <String>['Flutter', 'Hive', 'Supabase'],
    coverLabel: 'Work app',
    coverNote: 'Private: no screenshot, no download',
  ),
  Project(
    title: 'Quiz Me',
    blurb:
        'Ten-question science quiz with instant feedback and a score at the end.',
    chips: <String>['Flutter', 'Dart'],
    image: 'assets/images/QuizApp.png',
    codeUrl: 'https://github.com/Aly-exe/Quiz_App',
    apkUrl: 'https://www.mediafire.com/file/ttkpt7npu4rdhvz/Quiz_Me.apk/file',
    apkSize: '16.41 MB',
    apkUploaded: '20 Feb 2026',
  ),
  Project(
    title: 'Shop App',
    blurb: 'E-commerce flow with a product list, cart and checkout screens.',
    chips: <String>['Flutter', 'REST API'],
    coverLabel: 'Demo build',
    coverNote: 'Cart and checkout flow, REST API',
    butterCover: true,
    codeUrl: 'https://github.com/Aly-exe/Shop_App',
  ),
  Project(
    title: 'Agro',
    blurb:
        'Wheat-disease detection on the device with TensorFlow Lite. Still in progress.',
    chips: <String>['In progress', 'Flutter', 'TensorFlow Lite'],
    image: 'assets/images/Moc.jpg',
    codeUrl: 'https://github.com/Aly-exe/Agro',
  ),
];
