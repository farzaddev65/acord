import 'dart:convert';
import 'dart:io';

import 'package:bestdroid/app/extensions/extension.dart';
import 'package:bestdroid/app/models/model_device/device.dart';
import 'package:bestdroid/app/models/part/part.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:bestdroid/app/core/core.dart';
import 'package:bestdroid/app/models/code_list/code.dart';
import 'package:bestdroid/app/models/data_manager.dart';
import 'package:bestdroid/app/models/location_setting/location_settings.dart';
import 'package:bestdroid/app/view/utils/local_storage.dart';
import 'package:bestdroid/app/widgets/widgets.dart';
import 'package:bestdroid/generated/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_send_sms/flutter_send_sms.dart';
export 'package:flutter/material.dart';

export 'package:get/get_utils/src/extensions/context_extensions.dart';
export 'package:bestdroid/app/core/core.dart';
export 'package:bestdroid/app/core/get.dart';
export 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart' as per;

part 'constants.dart';

part 'utils.dart';

part 'theme.dart';

part 'futures.dart';

class Core {
  static Color baseColor = const Color(0xffdedede);
  static String defaultLocal = 'fa';
  static List<DeviceModel> deviceModelList = <DeviceModel>[
    DeviceModel(id: 2, model: Core.model2, selected: 0, countMultiPart: 6, hasWifi: 0),
    DeviceModel(id: 4, model: Core.model4, selected: 0, countMultiPart: 8, hasWifi: 0),
  ];
  static String versionNumber = '1.0';
  static int sdkVersion = 0;

  static String model2 = 'ACORD';
  static String model4 = 'ACORD+';

  static CodeModel get on => CodeModel(
    id: 1,
    model1: '*PASS*61#',
    model2: '*PASS*61#',
    model3: '*PASS*61#',
    model4: '*PASS*61#',
  );

  static CodeModel get off => CodeModel(
    id: 2,
    model1: '*PASS*60#',
    model2: '*PASS*60#',
    model3: '*PASS*60#',
    model4: '*PASS*60#',
  );

  static CodeModel get simCardInquiry => CodeModel(
    id: 4,
    model1: '*PASS*70#',
    model2: '*PASS*25#',
    model3: '*PASS*25#',
    model4: '*PASS*25#',
  );

  static CodeModel get stopDialing => CodeModel(
    id: 5,
    model1: '*PASS*52#',
    model2: '*PASS*68#',
    model3: '*PASS*68#',
    model4: '*PASS*68#',
  );

  static CodeModel get deviceReport => CodeModel(
    id: 6,
    model1: '*PASS*72#',
    model2: '*PASS*67#',
    model3: '*PASS*67#',
    model4: '*PASS*67#',
  );

  static CodeModel get output => CodeModel(
    id: 8,
    model1: '*PASS*IDSTATUS#',
    model2: '*PASS*58#IDSTATUS#',
    model3: '*PASS*58#IDSTATUS#',
    model4: '*PASS*58#IDSTATUS#',
  );

  static CodeModel get chargeCode => CodeModel(
    id: 8,
    model1: '*PASS*23#SHARGE#',
    model2: '*PASS*23#SHARGE#',
    model3: '*PASS*23#SHARGE#',
    model4: '*PASS*23#SHARGE#',
  );

  static CodeModel get partSet => CodeModel(
    id: 3,
    model1: '-',
    model2: '*PASS*62#',
    model3: '*PASS*62#',
    model4: '*PASS*62#',
  );

  static CodeModel get insertToMemory => CodeModel(
    id: 9,
    model1: '-',
    model2: '*PASS*MEMORY#PHONE#',
    model3: '*PASS*MEMORY#PHONE#',
    model4: '*PASS*MEMORY#PHONE#',
  );

  static CodeModel get deleteFromMemory => CodeModel(
    id: 10,
    model1: '-',
    model2: '*PASS*MEMORY##',
    model3: '*PASS*MEMORY##',
    model4: '*PASS*MEMORY##',
  );

  static CodeModel get showMemory => CodeModel(
    id: 11,
    model1: '-',
    model2: '*PASS*MEMORY#',
    model3: '*PASS*MEMORY#',
    model4: '*PASS*MEMORY#',
  );

  static CodeModel get callPriority => CodeModel(
    id: 12,
    model1: '-',
    model2: '*PASS*32#VAL#',
    model3: '*PASS*32#VAL#',
    model4: '*PASS*32#VAL#',
  );

  static CodeModel get deleteRemoteNumber => CodeModel(
    id: 13,
    model1: '-',
    model2: '*PASS*57#VAL#',
    model3: '*PASS*57#VAL#',
    model4: '*PASS*57#VAL#',
  );

  static CodeModel get alarmSilentExternalSpeaker => CodeModel(
    id: 14,
    model1: '-',
    model2: '*PASS*46#VAL#',
    model3: '*PASS*46#VAL#',
    model4: '*PASS*46#VAL#',
  );

  static CodeModel get alarmOnOffPower => CodeModel(
    id: 15,
    model1: '-',
    model2: '*PASS*47#VAL#',
    model3: '*PASS*47#VAL#',
    model4: '*PASS*47#VAL#',
  );

  static CodeModel get alarmOnOffConfidental => CodeModel(
    id: 16,
    model1: '-',
    model2: '*PASS*38#VAL#',
    model3: '*PASS*38#VAL#',
    model4: '*PASS*38#VAL#',
  );

  static CodeModel get alarmOnOffSmsReceivingReport => CodeModel(
    id: 18,
    model1: '-',
    model2: '*PASS*37#VAL#',
    model3: '*PASS*37#VAL#',
    model4: '*PASS*37#VAL#',
  );

  static CodeModel get setupStimulationType => CodeModel(
    id: 19,
    model1: '-',
    model2: '*PASS*31#VAL#',
    model3: '*PASS*31#VAL#',
    model4: '*PASS*31#VAL#',
  );

  static CodeModel get setupLanguageSMS => CodeModel(
    id: 20,
    model1: '-',
    model2: '*PASS*34#VAL#',
    model3: '*PASS*34#VAL#',
    model4: '*PASS*34#VAL#',
  );

  static CodeModel get defaultDialingSystem => CodeModel(
    id: 21,
    model1: '-',
    model2: '*PASS*33#VAL#',
    model3: '*PASS*33#VAL#',
    model4: '*PASS*33#VAL#',
  );

  static CodeModel get remoteControl => CodeModel(
    id: 22,
    model1: '-',
    model2: '*PASS*40#VAL#',
    model3: '*PASS*40#VAL#',
    model4: '*PASS*40#VAL#',
  );

  static CodeModel get setAlarmTime => CodeModel(
    id: 23,
    model1: '-',
    model2: '*PASS*43#VAL#',
    model3: '*PASS*43#VAL#',
    model4: '*PASS*43#VAL#',
  );

  static CodeModel get singleSirenSetting => CodeModel(
    id: 24,
    model1: '-',
    model2: '*PASS*44#VAL#',
    model3: '*PASS*44#VAL#',
    model4: '*PASS*44#VAL#',
  );

  static CodeModel get adjustTheTypeOfDingDong => CodeModel(
    id: 25,
    model1: '-',
    model2: '*PASS*50#VAL#',
    model3: '*PASS*50#VAL#',
    model4: '*PASS*50#VAL#',
  );

  static CodeModel get outputControl2WithMuteButton => CodeModel(
    id: 25,
    model1: '-',
    model2: '*PASS*52#VAL#',
    model3: '*PASS*52#VAL#',
    model4: '*PASS*52#VAL#',
  );

  static CodeModel get setArrivalTime => CodeModel(
    id: 26,
    model1: '-',
    model2: '*PASS*45#VAL#',
    model3: '*PASS*45#VAL#',
    model4: '*PASS*45#VAL#',
  );

  static CodeModel get setZoneSetting => CodeModel(
    id: 27,
    model1: '-',
    model2: '*PASS*59#XY#',
    model3: '*PASS*59#XY#',
    model4: '*PASS*59#XY#',
  );

  static CodeModel get setVolumeMainAlarm => CodeModel(
    id: 28,
    model1: '-',
    model2: '*PASS*30#1VAL#',
    model3: '*PASS*30#1VAL#',
    model4: '*PASS*30#1VAL#',
  );

  static CodeModel get setVolumeSingleAlarm => CodeModel(
    id: 29,
    model1: '-',
    model2: '*PASS*30#2VAL#',
    model3: '*PASS*30#2VAL#',
    model4: '*PASS*30#2VAL#',
  );

  static CodeModel get changeZoneName => CodeModel(
    id: 30,
    model1: '*PASS*7NUMBER#PARAM#',
    model2: '*PASS*7NUMBER#PARAM#',
    model3: '*PASS*7NUMBER#PARAM#',
    model4: '*PASS*7NUMBER#PARAM#',
  );

  static CodeModel get selectSimType => CodeModel(
    id: 31,
    model1: '-',
    model2: '*PASS*36#VAL#',
    model3: '*PASS*36#VAL#',
    model4: '*PASS*36#VAL#',
  );

  static CodeModel get auxReport => CodeModel(
    id: 48,
    model1: '-',
    model2: '*PASS*56#VAL#',
    model3: '*PASS*56#VAL#',
    model4: '*PASS*56#VAL#',
  );

  static CodeModel get turnTheDialerOnAndOff => CodeModel(
    id: 38,
    model1: '-',
    model2: '*PASS*42#VAL#',
    model3: '*PASS*42#VAL#',
    model4: '*PASS*42#VAL#',
  );

  static CodeModel get deviceShutdownReport => CodeModel(
    id: 37,
    model1: '-',
    model2: '*PASS*41#VAL#',
    model3: '*PASS*41#VAL#',
    model4: '*PASS*41#VAL#',
  );

  static CodeModel get remoteControlByContact => CodeModel(
    id: 40,
    model1: '-',
    model2: '*PASS*54#VAL#',
    model3: '*PASS*54#VAL#',
    model4: '*PASS*54#VAL#',
  );

  static CodeModel get twoStageShutdownOfTheDevice => CodeModel(
    id: 39,
    model1: '-',
    model2: '*PASS*53#VAL#',
    model3: '*PASS*53#VAL#',
    model4: '*PASS*53#VAL#',
  );

  static CodeModel get contactTheManagerThroughAFixedLine => CodeModel(
    id: 42,
    model1: '-',
    model2: '*PASS*39#VAL#',
    model3: '*PASS*39#VAL#',
    model4: '*PASS*39#VAL#',
  );

  static CodeModel get remoteSilentButtonFunction => CodeModel(
    id: 44,
    model1: '-',
    model2: '*PASS*49#VAL#',
    model3: '*PASS*49#VAL#',
    model4: '*PASS*49#VAL#',
  );

  static CodeModel get sendIncomingCallNumber => CodeModel(
    id: 47,
    model1: '-',
    model2: '*PASS*55#VAL#',
    model3: '*PASS*55#VAL#',
    model4: '*PASS*55#VAL#',
  );

  static CodeModel get changeTheBurglarAlarmPassword => CodeModel(
    id: 32,
    model1: '-',
    model2: '*PASS*29#NEWPASS#',
    model3: '*PASS*29#NEWPASS#',
    model4: '*PASS*29#NEWPASS#',
  );

  static CodeModel get fixedLineDialingType => CodeModel(
    id: 32,
    model1: '-',
    model2: '*PASS*35#VAL#',
    model3: '*PASS*35#VAL#',
    model4: '*PASS*35#VAL#',
  );

  static CodeModel get reportAPowerOutageByCalling => CodeModel(
    id: 32,
    model1: '-',
    model2: '*PASS*51#VAL#',
    model3: '*PASS*51#VAL#',
    model4: '*PASS*51#VAL#',
  );

  static CodeModel get changeTheMenuPassword => CodeModel(
    id: 32,
    model1: '-',
    model2: '*PASS*28#NEWPASS#',
    model3: '*PASS*28#NEWPASS#',
    model4: '*PASS*28#NEWPASS#',
  );

  static Rx<LocationSettingModel> selectLocationSettingModel = LocationSettingModel().obs;
  static Rx<DeviceModel> selectDeviceModel = DeviceModel().obs;
  static String automaticSmsLocationName = 'automaticSmsLocationName';
  static String automaticSmsLocationPhone = 'automaticSmsLocationPhone';
  static String automaticSmsLocationPassword = 'automaticSmsLocationPassword';
  static String automaticSmsLocationSelectedPartId = 'automaticSmsLocationSelectedPartId';
}

DeviceModel getModelSelected() {
  DeviceModel res = DeviceModel();
  List<DeviceModel> ff = Core.deviceModelList;
  int modelType = Core.selectLocationSettingModel.value.modelType ?? 1;
  res = ff[modelType - 1];
  return res;
}
