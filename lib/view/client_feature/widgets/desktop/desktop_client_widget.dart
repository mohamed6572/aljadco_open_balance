
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/desktop/widgets/client_gride.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/desktop/widgets/client_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/client_cubit.dart';

class DesktopClientWidget extends StatelessWidget {
  DesktopClientWidget({Key? key, required  this.scrollHelper}) : super(key: key);
  InfiniteScrollHelper scrollHelper;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClientCubit, ClientState>(
      builder: (context, state) {
        var cubit = ClientCubit.get(context);


        return  cubit.isTable == false && cubit.isGride == true
                ? ClientGride(
        scrollHelper: scrollHelper
          )
                : cubit.isTable == true && cubit.isGride == false
                    ? ClientTable(
            scrollHelper: scrollHelper
        )
                    : Container();
      },
      listener: (context, state) {},
    );
  }


}
