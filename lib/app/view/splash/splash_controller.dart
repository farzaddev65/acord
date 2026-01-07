import 'package:bestdroid/app/view/location_setting/location_setting_page.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:bestdroid/app/core/core.dart';
import 'package:bestdroid/app/models/data_manager.dart';
import 'package:bestdroid/app/view/utils/local_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

mixin SplashController {
  TextEditingController passwordController = TextEditingController();



  Future<void> insertDeviceModel({required VoidCallback action}) async {
    // List<DeviceModel> list = await DataManager.getDeviceModelList();
    // if (list.isEmpty) {
    //   // await DataManager.insertDeviceModel(DeviceModel(id: 1, model: Core.model1, selected: 1, countMultiPart: 0, hasWifi: 0));
    //   await DataManager.insertDeviceModel(DeviceModel(id: 2, model: Core.model2, selected: 0, countMultiPart: 2, hasWifi: 0));
    //   // await DataManager.insertDeviceModel(DeviceModel(id: 3, model: Core.model3, selected: 0, countMultiPart: 6, hasWifi: 0));
    //   await DataManager.insertDeviceModel(DeviceModel(id: 4, model: Core.model4, selected: 0, countMultiPart: 8, hasWifi: 0));
    // }
    // list = await DataManager.getDeviceModelList();
    // Core.deviceModelList=list;
    action();
  }

  Future<void> getVersion({required final VoidCallback action}) async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    Core.versionNumber = packageInfo.version;
    final deviceInfo = DeviceInfoPlugin();

    if (GetPlatform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      Core.sdkVersion=androidInfo.version.sdkInt;
    }

    action();
  }

  // Future<void> insertOutputModel({required VoidCallback action}) async {
  //   List list = await DataManager.getOutputModelList();
  //   if (list.isEmpty) {
  //     for (int i = 0; i < 24; i++) {
  //       await DataManager.insertOutputModel(OutputModel(
  //         id: i + 1,
  //         title: "${s.output} ${i + 1}",
  //         code: i + 1,
  //         status: 0,
  //         isMomentary: 0,
  //       ));
  //     }
  //   }
  //   action();
  // }

  Future<void> login() async {
    if (isWeb || isIos || Core.sdkVersion>34) {
      if (passwordController.text == (getString(DataManager.password) ?? AppConstants.defaultLoginPassword)) {
        push(const LocationSettingPage());
      } else {
        snackbarRed(title: s.error, subtitle: s.wrongPassword);
      }

    }else{
      var status = await Permission.sms.status;
      if (status.isDenied) {
        Permission.sms.request();
      } else {
        if (passwordController.text == (getString(DataManager.password) ?? AppConstants.defaultLoginPassword)) {
          offAll(const LocationSettingPage());
        } else {
          snackbarRed(title: s.error, subtitle: s.wrongPassword);
        }
      }
    }

  }

  // Future<void> checkParam() async {
  //   if (getBool(DataManager.biometricEnable)) {
  //     await checkBiometric();
  //     await getAvailableBiometrics();
  //     authenticate();
  //   }
  // }

  // Future<void> checkBiometric() async {
  //   bool _canCheckBiometric = false;
  //   try {
  //     _canCheckBiometric = await auth.canCheckBiometrics;
  //   } on PlatformException catch (e) {
  //     print(e);
  //   }
  //   canCheckBiometric(_canCheckBiometric);
  // }
  //
  // Future<void> getAvailableBiometrics() async {
  //   List<BiometricType> _availableBiometric = [];
  //   try {
  //     _availableBiometric = await auth.getAvailableBiometrics();
  //   } on PlatformException catch (e) {
  //     debugPrint(e.toString());
  //   }
  //
  //   availableBiometric(_availableBiometric);
  // }

}
