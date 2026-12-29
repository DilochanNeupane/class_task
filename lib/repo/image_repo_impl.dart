import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:task_1/repo/image_repo.dart';

class ImageRepoImpl  implements ImageRepo{
  final cloudinary = CloudinaryPublic(
      'x3oet33w', "project",
    cache: false,

  );

  @override
  Future<String> uploadImage(String filepath,) async{
    final response = await cloudinary.uploadFile(
      CloudinaryFile.fromFile(
      filepath,
      resourceType: CloudinaryResourceType.Image,
      folder: "project",
    ),
    );
    return response.secureUrl;
  }
  }
