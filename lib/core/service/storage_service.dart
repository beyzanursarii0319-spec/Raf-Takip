import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Galeriden resim seçme
  Future<File?> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (image != null) return File(image.path);
    return null;
  }

  // Resmi Storage'a yükleyip URL alma
  Future<String?> uploadShelfImage(File file, String shelfId) async {
    try {
      // Dosya yolunu belirliyoruz: shelves/uid.jpg
      Reference ref = _storage.ref().child('shelves').child('$shelfId.jpg');
      
      // Yükleme işlemi
      UploadTask uploadTask = ref.putFile(file);
      TaskSnapshot snapshot = await uploadTask;

      // Yüklenen resmin linkini al
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print("Resim yükleme hatası: $e");
      return null;
    }
  }
}