import 'package:aljadco_open_balance/view/home_feture/widgets/dashcoard_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/const/colors.dart';
import '../../core/const/styles.dart';
import '../../core/local_service/cubit/local_cubit.dart';
import '../../core/local_service/key_string.dart';
import '../../core/local_service/local_service.dart';
import '../../core/utils/utils.dart';
import '../accounent_future/account_statement_feature/account_statement_view.dart';
import '../client_feature/client_view.dart';
import '../login_feture/cubit/login_cubit.dart';
import '../sales_feture/widgets/invoice_return_sales/invoice_return.dart';
import '../sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/screen_settings_list_widget.dart';
import '../sales_feture/widgets/sale_offer_price/sale_offer_price.dart';
import '../sales_feture/widgets/sale_order/sale_order.dart';
import 'model/menu_item_model.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/dashboard_data_widget.dart';
import 'package:aljadco_open_balance/view/general_settings/my_tasks_feature/my_tasks_screen.dart';

class DashboardLayout extends StatefulWidget {
  const DashboardLayout({super.key});

  @override
  State<DashboardLayout> createState() => _DashboardLayoutState();
}

class _DashboardLayoutState extends State<DashboardLayout> {
  bool isCollapsed = false;
  int? expandedMenuIndex;
  MenuChildItem? selectedPage;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    print('---------------------======================-------------------');

    print(isChildScreenAllowed(LoginCubit.get(context).userRoles.obj?.screens, 'purchases', 'purchaseOrder'));
    print('---------------------======================-------------------');
    final List<MenuItemModel> menuItems = [
      // ClientView(),
      // CustomerServiceFeature(),
      // SalesFeture(),
      // StoreFeature(),
      //
      // PurchasesFeture(),
      // TransportFeature(),
      // DAddRentCars(),
      // StatmentFuture(),
      // AcountentFuture(),
      // PersonalAffairsFeature(),
      // ManufacturingView(),
      // RequstFeutureTest(),
      MenuItemModel(
          icon: Icons.dashboard_outlined,
          widget: SingleChildScrollView(
            child: DashboardScreen(
                model: LoginCubit.get(context).dashboardModel?.obj),
          ),
          title:
              '${AppLocalizations.of(context)!.translate(keyString.dashboard)}',
          children: []),
      MenuItemModel(
        icon: Icons.task_outlined,
        title: 'مهامي',
        widget: const MyTasksScreen(),
        children: [],
      ),
      MenuItemModel(
        icon: Icons.people_alt_outlined,
        title: '${AppLocalizations.of(context)!.translate(keyString.clients)}',
        children: [
          MenuChildItem(
              id: 0,
              text:
                  '${AppLocalizations.of(context)!.translate(keyString.clients)}',
              widget: ClientView())
        ],
      ),

      MenuItemModel(
        icon: Icons.shopping_basket_outlined,
        title: '${AppLocalizations.of(context)!.translate(keyString.sales)}',
        children: [
          MenuChildItem(
              id: 0,
              text:
                  '${AppLocalizations.of(context)!.translate(keyString.sales_return)}',
              widget: InvoiceReturn()),
          MenuChildItem(
              id: 1,
              text:
                  '${AppLocalizations.of(context)!.translate(keyString.invoices)}',
              widget: ScreenSettingsListWidget()),
          MenuChildItem(
              id: 2,
              text:
                  '${AppLocalizations.of(context)!.translate(keyString.sale_price_offer)}',
              widget: SalePriceOffer()),
          MenuChildItem(
              id: 3,
              text:
                  '${AppLocalizations.of(context)!.translate(keyString.sale_order)}',
              widget: SaleOrder())
        ],
      ),


    ];
    return Scaffold(
      body:  Row(
            children: [
              // 🧱 Sidebar
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isCollapsed ? 70 : 250,
                color: const Color(0xFF007A8E),
                child: Column(
                  children: [
                    // Header
                    Container(
                      height: 70,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: isCollapsed
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.spaceBetween,
                        children: [
                          if (!isCollapsed)
                            Row(
                              children: [
                                Image.asset(
                                  'assets/icon/logo.png',
                                  width: 40,
                                  height: 40,
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'INNOVATION',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          IconButton(
                            icon: Icon(
                              isCollapsed
                                  ? Icons.keyboard_double_arrow_right
                                  : Icons.keyboard_double_arrow_left,
                              color: Colors.white,
                            ),
                            onPressed: () =>
                                setState(() => isCollapsed = !isCollapsed),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: Colors.white30, height: 1),

                    // Menu list
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              itemCount: menuItems.length,
                              itemBuilder: (context, index) {
                                final item = menuItems[index];
                                final expanded = expandedMenuIndex == index;
                                final bool isParentSelected =
                                    item.children!.any(
                                  (c) => c == selectedPage,
                                );

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      color: isParentSelected ||
                                              index == selectedIndex
                                          ? AppColors.mainColor.withOpacity(0.2)
                                          : Colors.transparent,
                                      child: ListTile(
                                        leading: Icon(
                                          item.icon,
                                          color: isParentSelected ||
                                                  index == selectedIndex
                                              ? AppColors.mainColor
                                              : Colors.white,
                                        ),
                                        title: !isCollapsed
                                            ? Text(
                                                item.title,
                                                style: TextStyle(
                                                  color: isParentSelected ||
                                                          index == selectedIndex
                                                      ? AppColors.mainColor
                                                      : Colors.white,
                                                  fontSize: 16,
                                                  fontWeight:
                                                      isParentSelected ||
                                                              index ==
                                                                  selectedIndex
                                                          ? FontWeight.bold
                                                          : FontWeight.normal,
                                                ),
                                              )
                                            : null,
                                        trailing: item.children == null ||
                                                item.children!.isEmpty
                                            ? null
                                            : !isCollapsed
                                                ? Icon(
                                                    expanded
                                                        ? Icons.expand_less
                                                        : Icons.expand_more,
                                                    color: Colors.white,
                                                  )
                                                : null,
                                        onTap: () {
                                          setState(() {
                                            selectedIndex = index;
                                            if (item.children == null ||
                                                item.children!.isEmpty) {
                                              selectedPage = MenuChildItem(
                                                id: 0,
                                                text: item.title,
                                                widget: item.widget!,
                                              );
                                            } else {
                                              expandedMenuIndex =
                                                  expanded ? null : index;
                                            }
                                          });
                                        },
                                      ),
                                    ),

                                    // 🔽 Child items
                                    if (expanded && !isCollapsed)
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: item.children!.map((child) {
                                          final isSelected =
                                              selectedPage?.text == child.text;

                                          return InkWell(
                                            onTap: () {
                                              setState(() {
                                                selectedPage = child;
                                              });
                                            },
                                            child: Container(
                                              color: isSelected
                                                  ? AppColors.mainColor
                                                      .withOpacity(0.2)
                                                  : Colors.transparent,
                                              padding: const EdgeInsets.only(
                                                  right: 35, bottom: 6, top: 6),
                                              child: Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Text(
                                                  '- ${child.text}',
                                                  style: TextStyle(
                                                    color: isSelected
                                                        ? AppColors.mainColor
                                                        : Colors.white70,
                                                    fontSize: 14,
                                                    fontWeight: isSelected
                                                        ? FontWeight.bold
                                                        : FontWeight.normal,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                  ],
                                );
                              },
                            ),
                          ),
                          Divider(color: Colors.white30),
                          GestureDetector(
                            onTap: () {
                              context.read<LocaleCubit>().toggleLocale();
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.translate,
                                  color: AppColors.mainColor,
                                ),
                                if (!isCollapsed)
                                  SizedBox(
                                    width: 10,
                                  ),
                                if (!isCollapsed)
                                  Text(
                                    ' ${AppLocalizations.of(context)!.locale == Locale('ar') ? AppLocalizations.of(context)!.translate(keyString.arabic) : AppLocalizations.of(context)!.translate(keyString.english)}',
                                    style: AppStyles.bold16(context)
                                        .copyWith(color: AppColors.white),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          GestureDetector(
                            onTap: () {
                              LoginCubit.get(context).logout(context);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.login_outlined,
                                  color: AppColors.error,
                                ),
                                if (!isCollapsed)
                                  SizedBox(
                                    width: 10,
                                  ),
                                if (!isCollapsed)
                                  Text(
                                    '${AppLocalizations.of(context)!.translate(keyString.logout)}',
                                    style: AppStyles.bold16(context)
                                        .copyWith(color: AppColors.white),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Center(
                            child: Text(
                              Utils.versionApp,
                              style: AppStyles.bold18(context).copyWith(
                                  color: AppColors.mainColor,
                                  fontSize: isCollapsed ? 10 : 18),
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 🧱 Main content
              Expanded(
                child:selectedPage?.widget != null?selectedPage!.widget : Container(
                  color: Colors.grey.shade100,
                  child: Center(
                      child: BlocBuilder<LoginCubit, LoginState>(
                        builder: (context, state) {
                          final cubit = LoginCubit.get(context);

                          if (state is GetDashboardDataLoadingState) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          if (state is GetDashboardDataErrorState) {
                            return Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    state.error,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 16, color: Colors.red),
                                  ),

                                ],
                              ),
                            );
                          }

                          // لما ينجح
                          if (cubit.dashboardModel != null) {
                            return SingleChildScrollView(child: DashboardScreen(model: cubit.dashboardModel!.obj));
                          }

                          return const SizedBox();
                        },
                      )
                  ),
                ),
              ),
              // Expanded(
              //   child: Container(
              //     color: Colors.grey.shade100,
              //     child: Center(
              //       child: Text(
              //         selectedPage?.text ?? 'اختر صفحة من القائمة الجانبية',
              //         style: const TextStyle(fontSize: 22),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          )

    );
  }
}
