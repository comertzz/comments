import 'package:flutter/cupertino.dart';

class AppleCommentCard extends StatelessWidget {
  final int commentId;
  final String name;
  final String email;
  final String body;
  final VoidCallback onTap;
  const AppleCommentCard({
    super.key,
    required this.commentId,
    required this.name,
    required this.email,
    required this.body,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = CupertinoDynamicColor.resolve(
      CupertinoColors.secondarySystemGroupedBackground,
      context,
    );
    final shadowColor = CupertinoDynamicColor.resolve(
      CupertinoColors.black,
      context,
    );
    return Hero(
      tag: 'home-comment-${commentId.toString()}',
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),

          boxShadow: [
            BoxShadow(
              color: shadowColor.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            CupertinoListTile(
              onTap: onTap,
              backgroundColor: CupertinoColors.transparent,
              leading: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: CupertinoColors.activeBlue,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  name.isNotEmpty ? name[0].toUpperCase() : '?',
                  style: const TextStyle(
                    color: CupertinoColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                email,
                style: const TextStyle(
                  color: CupertinoColors.secondaryLabel,
                  fontSize: 13,
                ),
              ),
              trailing: const Icon(
                CupertinoIcons.info_circle,
                size: 20,
                color: CupertinoColors.systemGrey,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(height: 0.5, color: CupertinoColors.separator),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                body,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: CupertinoColors.systemGrey,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
