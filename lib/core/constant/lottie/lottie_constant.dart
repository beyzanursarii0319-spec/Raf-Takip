enum LottieItems { splashanimationshelf }

extension LottieItemsExtension on LottieItems {
  String _path() {
    switch (this) {
      case LottieItems.splashanimationshelf:
        return 'shelfsplash';
    }
  }

  String get lottiePath => 'assets/lottie/${_path()}.json';
}