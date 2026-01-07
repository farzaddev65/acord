import 'package:bestdroid/app/image_view_page.dart';
import 'package:bestdroid/app/view/help/help_page.dart';
import 'package:bestdroid/app/view/home/home_page.dart';
import 'package:bestdroid/app/view/location_setting/location_setting_page.dart';
import 'package:bestdroid/app/view/other_setting/other_setting_view.dart';
import 'package:bestdroid/app/view/outputs/home_update_output_page.dart';
import 'package:bestdroid/app/view/splash/splash_page.dart';
import 'package:bestdroid/app/view/utils/local_storage.dart';
import 'package:bestdroid/app/core/assets.dart';
import 'package:bestdroid/app/core/core.dart';
import 'package:bestdroid/app/extensions/extension.dart';
import 'package:bestdroid/app/models/data_manager.dart';
import 'package:bestdroid/app/view/home/home_controller.dart';
import 'package:bestdroid/app/widgets/Expandable_fab_widget.dart';
import 'package:bestdroid/app/widgets/traingle_pointer.dart';
import 'package:bestdroid/app/widgets/widgets.dart';
import 'package:bestdroid/pdf_viewer_page.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';

class HomeMainPage extends StatefulWidget {
  const HomeMainPage({
    required this.title,
    required this.on,
    required this.partSet,
    required this.off,
    super.key,
  });

  final String title;
  final String on;
  final String off;
  final String partSet;

  @override
  State<HomeMainPage> createState() => _HomeMainPageState();
}

class _HomeMainPageState extends State<HomeMainPage> with HomeController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    init(
      action: () {
        isLoading(false);
      },
    );
    super.initState();
  }

  Rx<bool> visiblePart = false.obs;
  Rx<int> status = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: _drawer(), //
      body: Stack(
        children: [
          SizedBox(
            width: screenWidth,
            height: screenHeight,
            child: image(
              Assets.backgroundImage,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            color: Colors.brown.withOpacity(0.6),
            width: screenWidth,
            height: screenHeight,
          ),
          Obx(
            () =>
                !isLoading
                    .value //
                ? SingleChildScrollView(
                    child: Column(
                      children: [
                        image(Assets.logo, width: 128),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          child:
                              Obx(() {
                                return !isLoading.value && selectLocationSettingModel.value.name != null
                                    ? Text(
                                        selectLocationSettingModel.value.name ?? '',
                                      ).displayLarge()
                                    : Text(s.installationLocation).displayLarge();
                              }).onTap(() async {
                                bool isChange = await Get.to(
                                  const LocationSettingPage(),
                                );
                                if (isChange) {
                                  init(
                                    action: () {
                                      isLoading(false);
                                    },
                                  );
                                }
                              }),
                        ),
                        SizedBox(height: 16),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _itemButton(
                                  icon: AppPng.on1,
                                  title: s.onSecurity,
                                  // ).onTap(() => sendCode(DataManager.on)),
                                ).onTap(() => sendCode2(Core.on)),
                                _itemButton(
                                  icon: AppPng.off1,
                                  title: s.offSecurity,
                                  // ).onTap(() => sendCode(DataManager.off)),
                                ).onTap(() => sendCode2(Core.off)),
                                _itemButton(
                                  icon: AppPng.partSet,
                                  title: s.partSet,
                                ).onTap(() => sendCode2(Core.partSet)),
                              ],
                            ).marginOnly(bottom: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _itemButton(
                                  icon: AppPng.on1,
                                  title: '${s.onSecurity} ${s.part}',
                                ).onTap(() {
                                  status(1);
                                  visiblePart(true);
                                }),

                                _itemButton(
                                  icon: AppPng.off1,
                                  title: '${s.offSecurity} ${s.part}',
                                ).onTap(() {
                                  status(0);
                                  visiblePart(true);
                                }),

                                // PopupMenuButton<int>(
                                //   onSelected: (value) {
                                //     String dd = selectLocationSettingModel.value.name ?? '';
                                //     sendMessage("${getCode2(Core.on)}$value#");
                                //     // switch (value) {
                                //     //   case 1:
                                //     //     sendCode("${getCode(DataManager.on)} + 1#");
                                //     //     break;
                                //     //   case 2:
                                //     //     sendCode("${getCode(DataManager.on)} + 2#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.on)} + 3#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.on)} + 4#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.on)} + 5#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.on)} + 6#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.on)} + 7#");
                                //     //     break;
                                //     //   case 4:
                                //     //     sendCode("${getCode(DataManager.on)} + 8#");
                                //     //     break;
                                //     // }
                                //   },
                                //   itemBuilder: (context) => const [
                                //     PopupMenuItem(
                                //       value: 1,
                                //       child: Text('پارت 1'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 2,
                                //       child: Text('پارت 2'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 3,
                                //       child: Text('پارت 3'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 4,
                                //       child: Text('پارت 4'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 5,
                                //       child: Text('پارت 5'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 6,
                                //       child: Text('پارت 6'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 7,
                                //       child: Text('پارت 7'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 8,
                                //       child: Text('پارت 8'),
                                //     ),
                                //   ],
                                //   child: _itemButton(
                                //     icon: AppPng.on1,
                                //     title: '${s.onSecurity} ${s.part}',
                                //   ),
                                // ),

                                // _itemButton(
                                //   icon: AppPng.on1,
                                //   title: '${s.onSecurity} ${s.part}',
                                // ).onTap((){
                                //
                                //
                                //   sendCode2(Core.onP1);
                                // }),
                                // PopupMenuButton<int>(
                                //   onSelected: (value) {
                                //     sendMessage("${getCode2(Core.off)}$value#");
                                //     // switch (value) {
                                //     //   case 1:
                                //     //     sendCode("${getCode(DataManager.off)} + 1#");
                                //     //     break;
                                //     //   case 2:
                                //     //     sendCode("${getCode(DataManager.off)} + 2#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.off)} + 3#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.off)} + 4#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode("${getCode(DataManager.off)} + 5#");
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode2(Core.offP6);
                                //     //     break;
                                //     //   case 3:
                                //     //     sendCode2(Core.offP7);
                                //     //     break;
                                //     //   case 4:
                                //     //     sendCode2(Core.offP8);
                                //     //     break;
                                //     // }
                                //   },
                                //   itemBuilder: (context) => const [
                                //     PopupMenuItem(
                                //       value: 1,
                                //       child: Text('پارت 1'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 2,
                                //       child: Text('پارت 2'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 3,
                                //       child: Text('پارت 3'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 4,
                                //       child: Text('پارت 4'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 5,
                                //       child: Text('پارت 5'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 6,
                                //       child: Text('پارت 6'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 7,
                                //       child: Text('پارت 7'),
                                //     ),
                                //     PopupMenuItem(
                                //       value: 8,
                                //       child: Text('پارت 8'),
                                //     ),
                                //   ],
                                //   child: _itemButton(
                                //     icon: AppPng.off1,
                                //     title: '${s.offSecurity} ${s.part}',
                                //   ),
                                // ),
                                // _itemButton(
                                //   icon: AppPng.off1,
                                //   title: '${s.offSecurity} ${s.part}',
                                // ).onTap(() => sendCode2(Core.offP1)),
                              ],
                            ).marginOnly(bottom: 16),//

                            Obx(() {
                              return Visibility(
                                visible: visiblePart.value,
                                child: Column(
                                  crossAxisAlignment: status.value==0?CrossAxisAlignment.end:CrossAxisAlignment.start,
                                  children: [
                                    TrianglePointer(width: 16,height: 16,color: Colors.white.withValues(alpha: 0.5)).marginSymmetric(horizontal: 64),
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white.withValues(alpha: 0.5)),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  size: 16,
                                                  Icons.close,
                                                  color: Colors.red,
                                                ),
                                              ).onTap(
                                                () => visiblePart(false),
                                              ),
                                              Text('پارت ها').labelLarge(fontSize: 22),
                                              Container(
                                                padding: EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  size: 16,
                                                  Icons.close,
                                                  color: Colors.transparent,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 8),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              _itemOnSmallButton(part: 1, status: status.value),
                                              _itemOnSmallButton(part: 2, status: status.value), //
                                              _itemOnSmallButton(part: 3, status: status.value),
                                              if (selectLocationSettingModel.value.modelType == 4) _itemOnSmallButton(part: 4, status: status.value),
                                            ],
                                          ),
                                          SizedBox(height: 8),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              if (selectLocationSettingModel.value.modelType != 4) _itemOnSmallButton(part: 4, status: status.value),
                                              _itemOnSmallButton(part: 5, status: status.value),
                                              _itemOnSmallButton(part: 6, status: status.value),
                                              if (selectLocationSettingModel.value.modelType == 4) _itemOnSmallButton(part: 7, status: status.value),
                                              if (selectLocationSettingModel.value.modelType == 4) _itemOnSmallButton(part: 8, status: status.value),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ).marginOnly(bottom: 16),
                              );
                            }),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                            //   children: [
                            //     _itemButton(
                            //       icon: AppPng.on1,
                            //       title: '${s.onSecurity} ${s.part} 2',
                            //     ).onTap(() => sendCode2(Core.onP2)),
                            //     _itemButton(
                            //       icon: AppPng.off1,
                            //       title: '${s.offSecurity} ${s.part} 2',
                            //     ).onTap(() => sendCode2(Core.offP2)),
                            //   ],
                            // ).marginOnly(bottom: 16),
                            /****************************************/
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _itemButton(
                                  icon: AppPng.estelamSimcart,
                                  title: s.simCardInquiry,
                                ).onTap(() => sendCode2(Core.simCardInquiry)),
                                _itemButton(
                                  icon: AppPng.sharjSimcart,
                                  title: s.simCardCharge,
                                ).onTap(() {
                                  getParamDialog(
                                    title: s.chargeCode,
                                    inputType: TextInputType.number,
                                    result: (param) {
                                      back();
                                      Future.delayed(const Duration(milliseconds: 1000), () {
                                        simCardCharge(param);
                                        setState(() {
                                          // Here you can write your code for open new view
                                        });
                                      });
                                    },
                                  );
                                }),
                                _itemButton(
                                  icon: AppPng.stop,
                                  title: s.stopDialing,
                                ).onTap(() => sendCode2(Core.stopDialing)),
                              ],
                            ).marginOnly(bottom: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _itemButton(
                                  icon: AppPng.zoneStatus,
                                  title: s.deviceReport,
                                ).onTap(() => sendCode2(Core.deviceReport)),
                                _itemButton(
                                  icon: AppPng.drawerPanelSetIcon,
                                  title: s.setting,
                                ).onTap(() => scaffoldKey.currentState!.openDrawer()),
                                _itemButton(
                                  icon: AppPng.drawerHelpSetIcon,
                                  title: s.userGuide,
                                ).onTap(
                                  () => push(
                                    BackView(
                                      images: [
                                        AppImage.help1,
                                        AppImage.help2,
                                      ],
                                      title: s.otherProducts,
                                    ),
                                  ),
                                ),
                              ],
                            ).marginOnly(bottom: 16),

                            // if (widget.partSet == DataManager.partSet)
                            //   _itemH(
                            //     icon: Assets.emergency,
                            //     title: s.emergencySiren,
                            //     startColor: Color(0xff0068bd),
                            //     endColor: Color(0xff277ecb),
                            //     //
                            //     itemColor: Color(0xffffffff),
                            //     width: screenWidth - 30,
                            //     opacity: 0.9,
                            //   ).onTap(() {
                            //     sendCode2(Core.emergencySiren);
                            //   }).marginOnly(bottom: 16),
                            // Row(
                            //   crossAxisAlignment: CrossAxisAlignment.center,
                            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                            //   children: [
                            //     _item(
                            //       icon: Assets.alarmOn,
                            //       height: 85,
                            //       title: s.arm,
                            //       opacity: 0.9,
                            //       startColor: Color(0xffff0000),
                            //       endColor: Color(0xfff82020),
                            //       itemColor: Color(0xffffffff), //
                            //     ).onTap(() {
                            //       sendCode(widget.on);
                            //     }).expanded(),
                            //     const SizedBox(width: 16),
                            //     _item(
                            //       icon: Assets.alarmOff,
                            //       height: 85,
                            //       title: s.disarm,
                            //       startColor: Color(0xff055b00),
                            //       endColor: Color(0xff217c1b),
                            //       itemColor: Color(0xffffffff),
                            //       opacity: 0.9,
                            //     ).onTap(() {
                            //       sendCode(widget.off);
                            //     }).expanded(),
                            //   ],
                            // ).marginOnly(bottom: 20),
                            // if (widget.partSet == DataManager.partSet)
                            //   _itemH(
                            //     icon: Assets.alarmPart,
                            //     title: s.partialArm,
                            //     width: screenWidth - 30,
                            //     startColor: Color(0xff0068bd),
                            //     endColor: Color(0xff277ecb),
                            //     //
                            //     itemColor: Color(0xffffffff),
                            //     opacity: 0.9,
                            //   ).onTap(() {
                            //     sendCode(widget.partSet);
                            //   }).marginOnly(bottom: 48),
                            // Row(
                            //   crossAxisAlignment: CrossAxisAlignment.center,
                            //   mainAxisAlignment: MainAxisAlignment.center,
                            //   children: [
                            //     _item(
                            //       height: 100,
                            //       icon: Assets.status,
                            //       title: s.status,
                            //       startColor: Color(0xff0068bd),
                            //       endColor: Color(0xff277ecb),
                            //       //
                            //       itemColor: Color(0xffffffff),
                            //       opacity: 0.7,
                            //     ).onTap(() {
                            //       sendCode2(Core.deviceReport);
                            //     }).expanded(),
                            //     const SizedBox(width: 8),
                            //     _item(
                            //       height: 100,
                            //       icon: Assets.setting,
                            //       title: s.setting,
                            //       startColor: Color(0xff0068bd),
                            //       endColor: Color(0xff277ecb),
                            //       //
                            //       itemColor: Color(0xffffffff),
                            //       opacity: 0.7,
                            //     ).onTap(() {
                            //       scaffoldKey.currentState!.openDrawer();
                            //     }).expanded(),
                            //     const SizedBox(width: 8),
                            //     _item(
                            //       height: 100,
                            //       icon: Assets.callback,
                            //       title: s.stopDialing,
                            //       startColor: Color(0xff0068bd),
                            //       endColor: Color(0xff277ecb),
                            //       //
                            //       itemColor: Color(0xffffffff),
                            //       opacity: 0.7,
                            //     ).onTap(() {
                            //       sendCode2(Core.stopDialing);
                            //     }).expanded(),
                            //   ],
                            // ),
                          ],
                        ).marginSymmetric(horizontal: 32),
                      ],
                    ),
                  )
                : const Center(
                    child: CircularProgressIndicator(),
                  ),
          ),
        ],
      ),
    ).safeArea();
  }

  Widget _item({
    double? width,
    double? height,
    double? opacity,
    Color? startColor,
    Color? endColor,
    Color? itemColor,
    required String icon,
    required String title,
  }) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      gradient: LinearGradient(
        begin: Alignment.bottomRight,
        end: Alignment.topLeft,
        colors: [
          startColor ?? Color(0xff2a2a2a),
          endColor ?? Color(0xff5d5c5d),
        ],
      ),
      // color: Colors.white.withOpacity(opacity ?? 0.8),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        image(
          icon,
          height: 36,
          color: itemColor ?? Colors.red,
        ).marginOnly(bottom: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          // ).bodyLarge(fontSize: 14, color: color),
        ).bodyLarge(fontSize: 14, color: itemColor ?? Colors.red),
      ],
    ),
  ).paddingSymmetric(vertical: 8).marginSymmetric(vertical: 8);

  Widget _itemH({
    double? width,
    double? height,
    double? opacity,
    Color? startColor,
    Color? endColor,
    Color? itemColor,
    required String icon,
    required String title,
  }) => Container(
    padding: const EdgeInsets.symmetric(vertical: 12),
    margin: const EdgeInsets.symmetric(vertical: 8),
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      gradient: LinearGradient(
        begin: Alignment.bottomRight,
        end: Alignment.topLeft,
        colors: [
          startColor ?? Color(0xff2a2a2a),
          endColor ?? Color(0xff5d5c5d),
        ],
      ),
      // color: Colors.white.withOpacity(opacity ?? 0.8),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        image(icon, height: 40, color: itemColor ?? Colors.red),
        const SizedBox(width: 8),
        Text(title).bodyLarge(fontSize: 18, color: itemColor ?? Colors.red),
      ],
    ),
  );

  Widget _drawer() => Drawer(
    child: Container(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          image(Assets.drawerPic02),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _drawerItems(
                      icon: Assets.location,
                      text: s.locationSetting,
                      onTap: () async {
                        bool isChange = await Get.to(
                          const LocationSettingPage(),
                        );
                        if (isChange) {
                          init(
                            action: () {
                              isLoading(false);
                            },
                          );
                        }
                      },
                    ),
                    _drawerItems(
                      icon: Assets.locationSetting,
                      text: s.otherSetting,
                      onTap: () {
                        if (Core.selectLocationSettingModel.value.id != null) {
                          if (isDebugMode) {
                            push(const OtherSettingView());
                          } else {
                            getParamDialog(
                              title: s.password,
                              inputType: TextInputType.number,
                              result: (param) {
                                if (param == (getString(DataManager.adminPassword) ?? AppConstants.defaultAdminPassword)) {
                                  back();
                                  push(const OtherSettingView());
                                } else {
                                  snackbarRed(title: s.warning, subtitle: s.wrongPassword);
                                }
                              },
                            );
                          }
                        } else {
                          snackbarRed(title: s.error, subtitle: s.selectedInstallationLocation);
                        }

                        // Get.toNamed(Routes.LOCATIONSETTING);
                      },
                    ),
                    _drawerItems(
                      icon: Assets.simcard2,
                      text: s.chargeIncrease,
                      onTap: () {
                        getParamDialog(
                          title: s.chargeCode,
                          inputType: TextInputType.number,
                          result: (param) {
                            back();
                            Future.delayed(const Duration(milliseconds: 1000), () {
                              simCardCharge(param);
                              setState(() {
                                // Here you can write your code for open new view
                              });
                            });
                          },
                        );
                      },
                    ),
                    _drawerItems(
                      icon: Assets.simCard,
                      text: s.remainingCharge,
                      onTap: () {
                        sendCode2(Core.simCardInquiry);
                      },
                    ),

                    _drawerItems(
                      icon: Assets.output,
                      text: s.outputsSetting,
                      onTap: () {
                        push(const HomeUpdateOutputPage());
                      },
                    ),

                    // _drawerItems(
                    //   icon: Assets.info,
                    //   text: s.aboutUs,
                    //   onTap: () {
                    //     launchUrl(Uri.parse('https://www.gsm.ir'));
                    //   },
                    // ),
                    _drawerItems(
                      icon: Assets.language,
                      text: s.language,
                      onTap: () {
                        if (Get.locale == const Locale("fa")) {
                          Get.updateLocale(const Locale("en"));
                          setData("locale", "en");
                        } else {
                          Get.updateLocale(const Locale("fa"));
                          setData("locale", "fa");
                        }
                        offAll(const HomePage());
                      },
                    ),

                    _drawerItems(
                      icon: Assets.help,
                      text: s.help,
                      onTap: () {
                        push(HelpView());
                      },
                    ),
                    _drawerItems(
                      icon: Assets.reset,
                      text: s.reset,
                      onTap: () {
                        showYesOrNoDialog(
                          title: s.warning,
                          description: s.sureReset,
                          action: () {
                            clearData();
                            Get.offAll(const SplashPage());
                          },
                        );
                      },
                    ),
                    // _drawerItems(
                    //   icon: Assets.info,
                    //   text: s.lastVersion,
                    //   onTap: () {
                    //     showYesOrNoDialog(
                    //       title: s.lastVersion,
                    //       description: s.lastVersionIsAvailable,
                    //       action: () {
                    //
                    //       },
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            child: Center(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Text(
                  "${s.version} ${Core.versionNumber}",
                  textDirection: TextDirection.ltr,
                ).bodyMedium(color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _drawerItems({required final String icon, required final String text, required final VoidCallback onTap}) => InkWell(
    hoverColor: Colors.transparent,
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      child: Row(
        children: [
          image(
            icon,
            width: 22,
            color: context.theme.dividerColor.withOpacity(0.8),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            width: 1,
            height: 24,
            color: context.theme.focusColor.withOpacity(0.2),
          ),
          Expanded(
            child: Text(text).bodyMedium(fontSize: 14),
          ),
        ],
      ),
    ),
  );

  Widget _itemButton({
    double? width,
    double? height,
    double? opacity,
    Color? startColor,
    Color? endColor,
    Color? itemColor,
    required String icon,
    required String title,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 78,
        height: 78,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        padding: EdgeInsets.all(16),
        child: image(
          icon,
          color: Colors.black54,
        ),
      ),
      SizedBox(height: 8),
      Text(title).bodyMedium(color: Colors.white),
    ],
  );

  Widget _itemOnSmallButton({
    required int part,
    required int status,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        padding: EdgeInsets.all(8),
        child: Text(
          'پارت $part',
          textAlign: TextAlign.center,
        ).bodyLarge(color: Colors.black),
      ).onTap(
        () {
          if (status == 0) {
            sendMessage("${getCode2(Core.off)}$part#");
          } else {
            sendMessage("${getCode2(Core.on)}$part#");
          }
          visiblePart(false);
        },
      ),
    ],
  );

  Widget _itemOffSmallButton({
    required int part,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        padding: EdgeInsets.all(8),
        child: Text(
          'پارت $part',
          textAlign: TextAlign.center,
        ).bodyLarge(color: Colors.black),
      ).onTap(
        () {
          sendMessage("${getCode2(Core.off)}$part#");
          visiblePart(false);
        },
      ),
    ],
  );
}
