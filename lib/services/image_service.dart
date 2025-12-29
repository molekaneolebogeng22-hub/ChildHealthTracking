// TODO Implement this library.
// services/image_service.dart
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ImageService {
  final ImagePicker _picker = ImagePicker();

  // Pick image from gallery
  Future<String?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 500,
        maxHeight: 500,
        imageQuality: 70,
      );

      if (image != null) {
        return image.path;
      }
    } catch (e) {
      print('Error picking image from gallery: $e');
    }
    return null;
  }

  // Take photo with camera
  Future<String?> takePhotoWithCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 500,
        maxHeight: 500,
        imageQuality: 70,
      );

      if (image != null) {
        return image.path;
      }
    } catch (e) {
      print('Error taking photo with camera: $e');
    }
    return null;
  }

  // Save profile image locally (without Firebase)
  Future<String?> saveProfileImageLocally(String imagePath) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_image_path', imagePath);
      return imagePath;
    } catch (e) {
      print('Error saving profile image locally: $e');
    }
    return null;
  }

  // Get profile image from local storage
  Future<String?> getProfileImage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('profile_image_path');
    } catch (e) {
      print('Error getting profile image: $e');
    }
    return null;
  }

  // Delete profile image
  Future<void> deleteProfileImage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('profile_image_path');
    } catch (e) {
      print('Error deleting profile image: $e');
    }
  }

  // Upload to Firebase Storage (optional - if you want cloud storage)
  Future<String?> uploadProfileImageToFirebase(String filePath) async {
    try {
      // If you want to use Firebase Storage, uncomment this section
      /*
      final String fileName = 'profile_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final Reference storageRef = FirebaseStorage.instance.ref().child('profile_images/$fileName');
      
      final UploadTask uploadTask = storageRef.putFile(File(filePath));
      final TaskSnapshot snapshot = await uploadTask;
      final String downloadUrl = await snapshot.ref.getDownloadURL();
      
      // Save URL to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_image_url', downloadUrl);
      
      return downloadUrl;
      */

      // For now, just save locally
      return await saveProfileImageLocally(filePath);
    } catch (e) {
      print('Error uploading profile image: $e');
    }
    return null;
  }
}
