import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../app/common/error_handler/failure.dart';
import '../../../../../../../app/shared/base_cubit/bse_cubit.dart';
import '../../../../../../../main.dart';
import '../../model/get_report_model.dart';
import '../../repo/repo_story_video.dart';


enum MoreApiTypes { getReport, storeReport }

class MoreFeaturesCubit extends BaseCubit<MoreApiTypes> {
  MoreFeaturesCubit() : super(MoreApiTypes.getReport);
  final StoryVideoRepo _categoryImp = StoryVideoImp();

  static MoreFeaturesCubit get([context]) => BlocProvider.of(context ?? navigatorKey.currentContext);

  GetReportModel? getReportModel;
  List<GetReportResponse> get report => getReportModel?.data ?? [];

  Future getReport() async => await fastFire<GetReportModel>(
    type: MoreApiTypes.getReport,
    fun: _categoryImp.getReport,
    onSuccess: (r) {
      getReportModel = r;
    },
  );
  // Future<Either<Failure, bool>> storeReport({required ClipDetailsResponse clip, required String? status, String? notes}) async {
  //   if (clip.id == null) return left(Failure(-1, "id is null", TypeMsg.error));
  //   clip.makeReport = true;
  //   return await fastFire<bool>(
  //       type: MoreApiTypes.storeReport,
  //       fun: () => _categoryImp.storeReport(clipId: clip.id!, status: status ?? '', notes: notes),
  //       onSuccess: (_) {},
  //       onFailure: (_) {
  //         clip.makeReport = false;
  //         fire(MoreApiTypes.storeReport);
  //       });
  // }
}
