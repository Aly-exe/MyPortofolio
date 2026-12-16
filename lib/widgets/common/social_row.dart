import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constants/site_info.dart';
import '../../core/utils/link_opener.dart';
import 'clickable.dart';

/// The row of social icons. Every link comes from site_info.dart, which keeps
/// the same accounts the previous version of the site used.
class SocialRow extends StatelessWidget {
  const SocialRow({
    super.key,
    this.size = 46,
    this.spacing = 10,
    this.color = Colors.white,
  });

  final double size;
  final double spacing;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: <Widget>[
        _SocialIcon(icon: FontAwesomeIcons.whatsapp, label: 'WhatsApp', url: kWhatsapp, size: size, color: color),
        _SocialIcon(icon: FontAwesomeIcons.facebook, label: 'Facebook', url: kFacebook, size: size, color: color),
        _SocialIcon(icon: FontAwesomeIcons.github, label: 'GitHub', url: kGithub, size: size, color: color),
        _SocialIcon(icon: FontAwesomeIcons.youtube, label: 'YouTube', url: kChannel, size: size, color: color),
        _SocialIcon(icon: FontAwesomeIcons.instagram, label: 'Instagram', url: kInstagram, size: size, color: color),
        _SocialIcon(icon: FontAwesomeIcons.linkedin, label: 'LinkedIn', url: kLinkedin, size: size, color: color),
        _SocialIcon(icon: FontAwesomeIcons.fileLines, label: 'CV', url: kCv, size: size, color: color),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({
    required this.icon,
    required this.label,
    required this.url,
    required this.size,
    required this.color,
  });

  final FaIconData icon;
  final String label;
  final String url;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      button: true,
      child: Clickable(
        onTap: () => openLink(url),
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: color.withOpacity(0.55), width: 2),
          ),
          child: FaIcon(icon, size: size * 0.42, color: color),
        ),
      ),
    );
  }
}
