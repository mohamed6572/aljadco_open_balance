import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/desktop/desktop_client_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/mobile/mobile_client_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/tablet/tablet_client_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_form_field.dart';
import '../../cubit/client_cubit.dart';
import '../../models/client_responce_model.dart';

class UpdateClientScreen extends StatefulWidget {
   UpdateClientScreen({Key? key}) : super(key: key);


  @override
  State<UpdateClientScreen> createState() => _UpdateClientScreenState();
}

class _UpdateClientScreenState extends State<UpdateClientScreen> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var cubit = ClientCubit.get(context);
   var client= cubit.clientResponse?.obj?.model;
   cubit.getPlaceName(double.tryParse(client?.latitude??'0.0')??0.0, double.tryParse(client?.longitude??'0.0')??0.0);

  }
  @override
  Widget build(BuildContext context) {
    var cubit = ClientCubit.get(context);

    return BlocConsumer<ClientCubit, ClientState>(
      listener: (context, state) {
        if (state is GetClientsError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is UpdateClientsError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is UpdateClientsLoading) {
          Utils.showLoadingScreen(context);
        }
        if (state is UpdateClientsSuccess) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarSuccess(context, message: state.message);
          cubit.placeName = '';
          cubit.getClientInit();
          cubit.getClients();
        }
        if (state is GetLocationNameError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is GetLocationNameLoading) {
          Utils.showLoadingScreen(context);
        }
        if (state is GetLocationNameSuccess) {
          Utils.hideLoadingScreen(context);
        }
        if (state is LunchMapError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is LunchMapLoading) {
          Utils.showLoadingScreen(context);
        }
        if (state is LunchMapSuccess) {
          Utils.hideLoadingScreen(context);
        }
      },
      builder: (context, state) {
        var client = cubit.clientResponse?.obj?.model;
        final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
        final screenWidth = MediaQuery.of(context).size.width;
        final isMobile = screenWidth < 600;

        return Scaffold(
          appBar: Utils.appBar(
            title: '${client?.nameAr}',
            context: context,
          ),
          body: state is LocationLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 16.w,
                          runSpacing: 0,
                          children: [
                            _buildResponsiveField(
                              context,
                              isMobile: isMobile,
                              isLandscape: isLandscape,
                              child: CustomFormField(
                                controller: cubit.nameAR,
                                label: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_ar)}',
                                hint: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_ar)}',
                                keyboardType: TextInputType.text,
                                validator: (v) {
                                  if (v!.isEmpty) {
                                    return '${AppLocalizations.of(context)?.translate(keyString.please_enter_client_name_ar)}';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            _buildResponsiveField(
                              context,
                              isMobile: isMobile,
                              isLandscape: isLandscape,
                              child: CustomFormField(
                                controller: cubit.nameEN,
                                label: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_en)}',
                                keyboardType: TextInputType.text,
                                hint: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_en)}',
                                validator: (v) => null,
                              ),
                            ),
                            _buildResponsiveField(
                              context,
                              isMobile: isMobile,
                              isLandscape: isLandscape,
                              child: CustomFormField(
                                controller: cubit.phoneN,
                                label: '${AppLocalizations.of(context)?.translate(keyString.phone_number)}',
                                hint: '${AppLocalizations.of(context)?.translate(keyString.phone_number)}',
                                keyboardType: TextInputType.phone,
                                validator: (v) {
                                  if (v!.isEmpty) {
                                    return '${AppLocalizations.of(context)?.translate(keyString.please_enter_phone_number)}';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            _buildResponsiveField(
                              context,
                              isMobile: isMobile,
                              isLandscape: isLandscape,
                              child: CustomFormField(
                                controller: cubit.taxN,
                                label: '${AppLocalizations.of(context)?.translate(keyString.tax_number)}',
                                hint: '${AppLocalizations.of(context)?.translate(keyString.tax_number)}',
                                keyboardType: TextInputType.number,
                                validator: (v) {
                                  if (v!.isEmpty) {
                                    return '${AppLocalizations.of(context)?.translate(keyString.please_enter_tax_number)}';
                                  }
                                  if (v.length != 15) {
                                    return '${AppLocalizations.of(context)?.translate(keyString.the_tax_number_must_be_15_digits)}';
                                  }
                                  if (!RegExp(r'^[0-9]*$').hasMatch(v)) {
                                    return '${AppLocalizations.of(context)?.translate(keyString.the_tax_number_must_be_numbers)}';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            _buildResponsiveField(
                              context,
                              isMobile: isMobile,
                              isLandscape: isLandscape,
                              child: CustomFormField(
                                controller: cubit.descountN,
                                label: '${AppLocalizations.of(context)?.translate(keyString.discount_percentage)}',
                                hint: '${AppLocalizations.of(context)?.translate(keyString.discount_percentage)}',
                                keyboardType: TextInputType.number,
                                validator: (v) {
                                  if (!RegExp(r'^[0-9]*$').hasMatch(v ?? '')) {
                                    return '${AppLocalizations.of(context)?.translate(keyString.the_discount_percentage_must_be_numbers)}';
                                  }
                                  if (double.tryParse(v!)! > 100) {
                                    return '${AppLocalizations.of(context)?.translate(keyString.the_discount_percentage_must_be_between_0_and_100)}';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            _buildResponsiveField(
                              context,
                              isMobile: isMobile,
                              isLandscape: isLandscape,
                              isFullWidth: true,
                              child: Column(
                                children: [
                                  CustomFormField(
                                    controller: cubit.address,
                                    lines: 2,
                                    label: '${AppLocalizations.of(context)?.translate(keyString.address)}',
                                    keyboardType: TextInputType.text,
                                    hint: '${AppLocalizations.of(context)?.translate(keyString.address)}',
                                    validator: (v) {
                                      if (v!.isEmpty) {
                                        return '${AppLocalizations.of(context)?.translate(keyString.please_enter_address)}';
                                      }
                                      return null;
                                    },
                                  ),
                                  CustomFormField(
                                    controller: cubit.nationalAddress,
                                    lines: 2,
                                    label: '${AppLocalizations.of(context)?.translate(keyString.national_address)}',
                                    keyboardType: TextInputType.text,
                                    hint: '${AppLocalizations.of(context)?.translate(keyString.national_address)}',
                                    validator: (v) {
                                      if (v!.isEmpty) {
                                        return '${AppLocalizations.of(context)?.translate(keyString.please_enter_address)}';
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        const Divider(),
                        _buildLocationSection(context, cubit),
                        SizedBox(height: 20.h),
                        const Divider(),
                        _buildBranchSection(context, cubit, client),
                        SizedBox(height: 30.h),
                        CustomButton(
                          height: 50,
                          onTap: () {
                            client?.isCollectTypeByInvoice = false;
                            cubit.updateClient(client!);
                          },
                          text: '${AppLocalizations.of(context)?.translate(keyString.update_client)}',
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildResponsiveField(BuildContext context,
      {required Widget child, required bool isMobile, required bool isLandscape, bool isFullWidth = false}) {
    double width;
    if (isFullWidth || isMobile) {
      width = MediaQuery.of(context).size.width - 32.w;
    } else {
      width = (MediaQuery.of(context).size.width - 48.w) / (isLandscape ? 3 : 2);
    }
    return SizedBox(width: width, child: child);
  }

  Widget _buildLocationSection(BuildContext context, ClientCubit cubit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (cubit.placeName != '' && cubit.placeName != null)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Text('${AppLocalizations.of(context)?.translate(keyString.address)} : ${cubit.placeName}'),
          ),
        Center(
          child: SizedBox(
            width: 200.w,
            child: CustomButton(
              onTap: () => cubit.getLocationData(),
              text: '${AppLocalizations.of(context)?.translate(keyString.update_location)}',
            ),
          ),
        ),
        SizedBox(height: 16.h),
        LayoutBuilder(builder: (context, constraints) {
          final isSmall = constraints.maxWidth < 500;
          return isSmall
              ? Column(
                  children: [
                    _buildMapPreview(cubit),
                    SizedBox(height: 10.h),
                    _buildLocationDetails(context, cubit),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _buildMapPreview(cubit)),
                    SizedBox(width: 16.w),
                    Expanded(flex: 2, child: _buildLocationDetails(context, cubit)),
                  ],
                );
        }),
      ],
    );
  }

  Widget _buildMapPreview(ClientCubit cubit) {
    if (cubit.latitude == null || cubit.longitude == null || cubit.latitude == 0.0 || cubit.longitude == 0.0) {
      return Container(
        height: 150.h,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: const Center(child: Text('الموقع غير متوفر')),
      );
    }
    return GestureDetector(
      onTap: () => cubit.openMap(cubit.latitude ?? 0.0, cubit.longitude ?? 0.0),
      child: Container(
        height: 150.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          image: const DecorationImage(
            image: NetworkImage('https://miro.medium.com/v2/1*8ZhgsyCNQRDaKEB7Rk_Udw.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildLocationDetails(BuildContext context, ClientCubit cubit) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildCoord(context, 'Long', cubit.longitude),
        SizedBox(height: 10.h),
        _buildCoord(context, 'Lat', cubit.latitude),
      ],
    );
  }

  Widget _buildCoord(BuildContext context, String label, num? val) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: '$label\n', style: AppStyles.bold14(context).copyWith(color: AppColors.black)),
          TextSpan(
              text: '${val ?? 0.0}',
              style: AppStyles.bold16(context).copyWith(color: AppColors.selectedColor)),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildBranchSection(BuildContext context, ClientCubit cubit, dynamic client) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: CustomFormField(
                hint: '${AppLocalizations.of(context)?.translate(keyString.add_branch)}',
                validator: (v) => null,
                controller: cubit.branchName,
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: CustomButton(
                height: 50,
                onTap: () {
                  if (cubit.branchName.text.isNotEmpty) {
                    cubit.clientBranchs?.add(client!.copyWith(
                      nameAr: cubit.branchName.text,
                      createdBy: userData?.nameAr,
                    ));
                    setState(() {});
                    cubit.branchName.clear();
                  }
                },
                text: '${AppLocalizations.of(context)?.translate(keyString.add_branch)}',
              ),
            )
          ],
        ),
        if (cubit.clientBranchs != null && cubit.clientBranchs!.isNotEmpty)
          Container(
            height: 200.h,
            margin: EdgeInsets.only(top: 10.h),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.mainColor.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: ListView.separated(
              separatorBuilder: (context, index) => const Divider(),
              itemCount: cubit.clientBranchs?.length ?? 0,
              itemBuilder: (context, index) {
                var branch = cubit.clientBranchs![index];
                return ListTile(
                  title: Text('${branch.nameAr}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      cubit.clientBranchs?.removeAt(index);
                      setState(() {});
                    },
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

