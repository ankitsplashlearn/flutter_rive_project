import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

/// Provider class for managing Rive animations
/// This is a simplified version adapted for flutter_rive_project
class RiveAnimationProvider {
  late Widget _animation; // cached widget
  bool _animationCached = false;
  FileLoader? _fileLoader;

  /// Gets or creates a Rive animation widget
  /// [assetPath] - Path to the .riv file in assets
  Widget getRiveAnimation({
    required String assetPath,
  }) {
    if (!_animationCached) {
      // Create FileLoader from asset
      _fileLoader = FileLoader.fromAsset(
        assetPath,
        riveFactory: Factory.flutter,
      );

      _animation = RiveWidgetBuilder(
        fileLoader: _fileLoader!,
        onLoaded: (state) {
          debugPrint('Rive animation loaded successfully');
        },
        builder: (context, state) {
          switch (state) {
            case RiveLoading():
              return const Center(
                child: CircularProgressIndicator(),
              );
            case RiveFailed():
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error loading animation',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.error.toString(),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            case RiveLoaded():
              return RiveWidget(
                controller: state.controller,
                fit: Fit.contain,
              );
          }
        },
      );

      _animationCached = true;
    }

    return _animation;
  }

  /// Dispose method to clean up resources
  void dispose() {
    _fileLoader?.dispose();
    _fileLoader = null;
    _animationCached = false;
  }
}
