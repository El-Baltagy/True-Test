import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bse_cubit.dart';

class BlockBuilderWidget<Cubit extends BaseCubit<S>, S> extends StatelessWidget {
  final List<S> types;
  final Widget Function(S currentApi) body;
  final Widget Function(S currentApi)? loading;
  final Widget Function(S currentApi)? error;
  final Widget Function(S currentApi)? fetchMore;
  /// >> if only body this will ignore other cases
  final bool showOnlyBodyInAllCases;

  const BlockBuilderWidget({
    super.key,
    required this.body,
    this.loading,
    this.error,
    required this.types,
    this.fetchMore,
    this.showOnlyBodyInAllCases = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Cubit, BaseState>(
      buildWhen: (p, c) => types.contains(c.type),
      builder: (context, state) {
        BaseCubit cubit = context.read<Cubit>();
        var currentState = cubit.stateOf(state.type);
        log("builder context.read<$Cubit>().stateOf(${state.type}) : $currentState", level: 1);
        if (showOnlyBodyInAllCases) return body(state.type); // if only body this will ignore other cases
        if (currentState.isDone()) return body(state.type);
        if (currentState.isLoading()) return loading != null ? loading!(state.type) : const SizedBox();
        if (currentState.isError()) return error != null ? error!(state.type) : const SizedBox();
        if (currentState.isPaginationLoadMore()) return fetchMore != null ? fetchMore!(state.type) : body(state.type);
        return const SizedBox();
      },
    );
  }
}
