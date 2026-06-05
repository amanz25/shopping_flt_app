import 'package:flutter/material.dart';

class SocialMediaFooter extends StatelessWidget {
  final VoidCallback onFacebookTap;
  final VoidCallback onGoogleTap;

  const SocialMediaFooter({
    super.key,
    required this.onFacebookTap,
    required this.onGoogleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onGoogleTap,
          child: Container(
            constraints: const BoxConstraints(minWidth: 100, minHeight: 70),
            alignment: Alignment.center,
            padding: const EdgeInsets.all(20.0),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(25.0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Image.asset(
              'asset/gmail_icon.png',
              width: 30,
              height: 30,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(width: 30.0),
        GestureDetector(
          onTap: onFacebookTap,
          child: Container(
            constraints: const BoxConstraints(minWidth: 100, minHeight: 70),
            alignment: Alignment.center,
            padding: const EdgeInsets.all(20.0),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(25.0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.facebook_outlined,
              color: Colors.blue,
              size: 30,
            ),
          ),
        ),
      ],
    );
  }
}
