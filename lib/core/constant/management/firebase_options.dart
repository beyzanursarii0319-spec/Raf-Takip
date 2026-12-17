import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    throw UnsupportedError('Bu platform henüz yapılandırılmadı.');
  }

  // BURAYI KONSOLDAN ALDIĞIN BİLGİLERLE DOLDUR
  static const FirebaseOptions web = FirebaseOptions(
   apiKey: "AIzaSyCW-Dzs5FxV9dvdRTDrgiPT2dVqbLLrgqk",
  authDomain: "smart-shelf-arudino.firebaseapp.com",
  projectId: "smart-shelf-arudino",
  storageBucket: "smart-shelf-arudino.firebasestorage.app",
  messagingSenderId: "930145874387",
  appId: "1:930145874387:web:dd5491734d99defddbbf26"
  );
 
}