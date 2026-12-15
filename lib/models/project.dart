/// One sleeve on the shelf, and one row in the downloads section when it has
/// an apkUrl.
class Project {
  final String title;
  final String blurb;
  final List<String> chips;
  final String image;
  final String coverLabel;
  final String coverNote;
  final bool butterCover;
  final String codeUrl;
  final String apkUrl;
  final String apkSize;
  final String apkUploaded;
  final String icon;

  const Project({
    required this.title,
    required this.blurb,
    required this.chips,
    this.image = '',
    this.coverLabel = '',
    this.coverNote = '',
    this.butterCover = false,
    this.codeUrl = '',
    this.apkUrl = '',
    this.apkSize = '',
    this.apkUploaded = '',
    this.icon = '',
  });
}
