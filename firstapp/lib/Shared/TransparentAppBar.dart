import 'package:flutter/material.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  const TransparentAppBar({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: title != null
          ? Text(
              title!,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            )
          : null,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        iconSize: 40.0,
        icon: Icon(Icons.chevron_left),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
