import 'package:bestdroid/app/models/data_manager.dart';
import 'package:bestdroid/app/view/other_setting/other_setting_controller.dart';
import 'package:bestdroid/app/core/core.dart';
import 'package:bestdroid/app/view/other_setting/other_setting_view.dart';

class OtherSettingPage4View extends StatefulWidget {
  const OtherSettingPage4View({super.key});

  @override
  State<OtherSettingPage4View> createState() => _OtherSettingPage4ViewState();
}

class _OtherSettingPage4ViewState extends State<OtherSettingPage4View> with OtherSettingController {
  @override
  void initState() {
    setZoneParam();

    setRemoteZoneName();
    setCallPriorityParam();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: ListView(
        children: [
          item(title: s.remoteSilentButtonFunction, params: <String>[ s.turnOnSilently,s.semiActivation], model: Core.remoteSilentButtonFunction),
          item(title: s.contactTheManagerThroughAFixedLine, model: Core.contactTheManagerThroughAFixedLine),
          item(title: s.fixedLineDialingType,params:<String>[ s.ton,s.pulse], model: Core.fixedLineDialingType),
          item(title: s.deviceShutdownReport, model: Core.deviceShutdownReport),
          item(title: s.turnTheDialerOnAndOff, model: Core.turnTheDialerOnAndOff),
          item(title: s.twoStageShutdownOfTheDevice, model: Core.twoStageShutdownOfTheDevice),
          item(title: s.remoteControlByContact, model: Core.remoteControlByContact),
          item(title: s.reportAPowerOutageByCalling, model: Core.reportAPowerOutageByCalling),
          item(title: s.sendIncomingCallNumber, model: Core.sendIncomingCallNumber),

        ],
      ),
    );
  }

// Widget _remoteRename() {
//   return Obx(() => DropDownWidget(
//         title: "${selectRemoteMode.value.title}  ",
//         items: remoteModelList.map((element) => element.title).toList(),
//         itemSelected: (items) {
//           selectRemoteMode(remoteModelList.where((p0) => p0.title == items.first).toList().first);
//         },
//       ));
// }
}
