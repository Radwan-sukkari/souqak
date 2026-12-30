import 'package:flutter/material.dart';
import 'package:ur_comfort_app/generated/assets.dart';
import '../../../../../core/bloc/app_state_bloc.dart';
import '../../common/size.dart';

class BlocStateDataBuilder<T> extends StatelessWidget {
  const BlocStateDataBuilder({
    super.key,
    required this.data,
    this.onLoading,
    this.onFailed,
    this.onInit,
    required this.onSuccess,
  });

  final BlocStateData<T> data;
  final Widget? onLoading;
  final Widget? onFailed;
  final Widget? onInit;
  final Widget Function(T? data) onSuccess;

  @override
  Widget build(BuildContext context) {
    if (data.isLoading) {
      return onLoading ?? Text("loading");
    }
    if (data.isFailed) {
      return  onFailed?? Column(
        children: [

          Image.asset(Assets.imagesNoInternet,width: width(170),height: height(170),),
          Text(
            " يرجى التحقق من اتصالك بالشبكة وفي حال التأكد من جودة الانترنت حاول لاحقا",
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 13
            ),
          ),
        ],
      );
    }
    if (data.isInit) {
      return onInit ?? const SizedBox.shrink();
    }
    return onSuccess(data.data);
  }
}
