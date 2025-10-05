import 'dart:io';

import 'package:ricoh_theta/ricoh_theta.dart';
import 'package:path_provider/path_provider.dart';
import 'package:gallery_saver/gallery_saver.dart';


class RacohThetaService {
  final _ricohThetaPlugin = RicohTheta();

  Future<bool> connect(String ip) async {
    try {
      await _ricohThetaPlugin.setTargetIp(ip);
      return await _ricohThetaPlugin.getDeviceInfo() != null;
    } catch (e) {
      return false;
    }
  }

  Future<void> takePicture() async {
    Directory appDocDir = await getApplicationDocumentsDirectory();
    final takenPhotoInfo = await _ricohThetaPlugin.takePicture(appDocDir.path);

    if (takenPhotoInfo == null) {
      return;
    }

    await GallerySaver.saveImage('${appDocDir.path}/${takenPhotoInfo.fileName}');
  }
}