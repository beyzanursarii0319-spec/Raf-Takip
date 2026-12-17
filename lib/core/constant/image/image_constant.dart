import 'package:flutter/material.dart';

enum ImageItems {
  logo,
  shelf1,
  shelf2,
  shelf3,
  shelf4,
  shelf5,
  tomatoCan,
  tomatoCan2,
  soapPackage,
  soapPackage2,
  flourBag,
  flourBag2,
  detergentBottle,
  detergentBottle2,
  userProfile,
  icHome,
  home1,
  home2,
  home3,
  home4,
  home5;
}

extension ImageItemsExtension on ImageItems {
  // Dosya isimlerini burada yönetiyoruz
  String _path() {
    switch (this) {
      case ImageItems.logo:
        return 'app_logo';
      case ImageItems.shelf1:
        return 'shelf1';
      case ImageItems.shelf2:
        return 'shelf2';
      case ImageItems.shelf3:
        return 'shelf3';
      case ImageItems.shelf4:
        return 'shelf4';
      case ImageItems.shelf5:
        return 'shelf5';
      case ImageItems.userProfile:
        return 'ic_user_placeholder';
      case ImageItems.icHome:
        return 'ic_home';
      case ImageItems.tomatoCan:
        return 'tomatoCan';
      case ImageItems.tomatoCan2:
        return 'tomatoCan2';
      case ImageItems.soapPackage:
        return 'soap';
      case ImageItems.soapPackage2:
        return 'soap2';
      case ImageItems.flourBag:
        return 'flourBag';
      case ImageItems.flourBag2:
        return 'flourBag2';
      case ImageItems.detergentBottle:
        return 'detergente1';
      case ImageItems.detergentBottle2:
        return 'detergente2';
      case ImageItems.home1:
        return 'home1';
      case ImageItems.home2:
        return 'home2';
      case ImageItems.home3:
        return 'home3';
      case ImageItems.home4:
        return 'home4';
      case ImageItems.home5:
        return 'home5';
    }
  }

  // PNG dosyaları için tam yol
  String get imagePath => 'assets/image/${_path()}.jpg';

  // Eğer bazı ikonların SVG ise ikinci bir getter ekleyebilirsin
  String get svgPath => 'assets/icons/${_path()}.svg';

  // Widget olarak doğrudan çağırmak istersen:
  Widget get toWidget => Image.asset(imagePath);
}