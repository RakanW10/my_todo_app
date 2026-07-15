import 'package:flutter/material.dart';

class LoadingOverlay extends StatelessWidget {
  final bool showLoader;
  final bool dimBackground;

  const LoadingOverlay({super.key, required this.showLoader, this.dimBackground = true});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: showLoader,
      child: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: dimBackground ? Theme.of(context).colorScheme.inverseSurface.withOpacity(0.5) : Colors.transparent,
        child: Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary)),
      ),
    );
  }
}
