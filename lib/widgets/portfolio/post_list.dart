import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/link_opener.dart';
import '../../models/post.dart';

/// The list the Writing section switches to once there is at least one post.
class PostList extends StatelessWidget {
  const PostList({super.key, required this.posts, required this.metrics});

  final List<Post> posts;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List<Widget>.generate(posts.length, (int i) {
        final Post post = posts[i];
        return InkWell(
          onTap: () => openLink(post.url),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: stacked ? 12 : 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        post.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: kInk,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        post.summary,
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.5,
                          color: kBodyInk,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  post.date.toUpperCase(),
                  style: labelStyle(9.5, kMutedInk),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
