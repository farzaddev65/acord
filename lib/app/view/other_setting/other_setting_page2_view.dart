import 'package:bestdroid/app/models/data_manager.dart';
import 'package:bestdroid/app/view/other_setting/other_setting_controller.dart';
import 'package:bestdroid/app/core/core.dart';
import 'package:bestdroid/app/view/other_setting/other_setting_view.dart';

class OtherSettingPage2View extends StatefulWidget {
  const OtherSettingPage2View({super.key});

  @override
  State<OtherSettingPage2View> createState() => _OtherSettingPage2ViewState();
}

class _OtherSettingPage2ViewState extends State<OtherSettingPage2View> with OtherSettingController {
  @override
  void initState() {
    super.initState();
    setZoneParam();

    setRemoteZoneName();
    setCallPriorityParam();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: ListView(
        children: [
          item(title: s.setExternalSpeakerMuteAlert, model: Core.alarmSilentExternalSpeaker),
          item(title: s.setPowerOffAndOnAlert, model: Core.alarmOnOffPower),
          item(title: s.confidentialOnAndOffReport, model: Core.alarmOnOffConfidental),
          item(title: s.setToSendSmsReceivingReports, model: Core.alarmOnOffSmsReceivingReport),
          item(title: s.selectTheDeviceOperator, params: <String>[s.irancell, s.mci], model: Core.selectSimType),
          item(title: s.auxReport, model: Core.auxReport),
          // item(title: s.onOffDialler, model: Core.onOffDialler),
          // item(title: s.onRemember, model: Core.onRemember),
          // item(title: s.remoteControlCid, model: Core.remoteControlCid),
          // item(title: s.offSystem2step, model: Core.offSystem2step),
          // item(title: s.outputDorOpen, model: Core.outputDorOpen),
          // item(title: s.callAdminByPhone, model: Core.callAdminByPhone),
          // item(title: s.silentFunction, model: Core.silentFunction),
          // item(title: s.outputControlBySilent, model: Core.outputControlBySilent),
          // item(title: s.sendNumberInputDial, model: Core.sendNumberInputDial),
        ],
      ),
    );
  }
}
