import 'dart:io';
import 'package:image_picker/image_picker.dart';

class GetImage{
  static Future<File?> getImage() async {
    File? image;
    final picker = ImagePicker();
    print(">>>>>>>>>>>>>>>>>>>>>>>>>>>1");
    final pickerFile = await picker.pickImage(source: ImageSource.gallery);
    print(">>>>>>>>>>>>>>>>>>>>>>>>>>>2");
      if (pickerFile != null) {
        image = File(pickerFile.path);
      } else {
        print('No photo');
      }
      return image;
  }
}

class GetVideo{
  static Future<File?> getVideo() async {
    File? video;
    final picker = ImagePicker();
    print(">>>>>>>>>>>>>>>>>>>>>>>>>>>1");
    final pickerFile = await picker.pickVideo(source: ImageSource.gallery);
    print(">>>>>>>>>>>>>>>>>>>>>>>>>>>2");
    if (pickerFile != null) {
      video = File(pickerFile.path);
    } else {
      print('No video');
    }
    return video;
  }
}