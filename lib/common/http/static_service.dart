import 'package:rey_test_app/common/const/constants.dart';
import 'package:rey_test_app/common/http/api_service.dart';
import 'package:rey_test_app/common/utils/global.dart';
import 'package:rey_test_app/common/utils/static_data.dart';
import 'package:rey_test_app/models/living_style_model.dart';

class StaticService extends ApiService {

  static final StaticService _instance = StaticService._internal();
  StaticService._internal();
  factory StaticService() => _instance;


  @override
  Future<List<LivingStyleModel>> getLivingStyles() async{
    var result = StaticData.live_styles;
    return result.map((e) => LivingStyleModel.fromJson(e)).toList();
  }

  @override
  Future<List<LivingStyleModel>> getOtherExperiences()  async{
   var result = StaticData.other_experiences;
    return result.map((e) => LivingStyleModel.fromJson(e)).toList();
  }

  @override
  Future<List<LivingStyleModel>> getTrips() async {
    var result = StaticData.trips;
    return result.map((e) => LivingStyleModel.fromJson(e)).toList();
  }

  @override
  Future<String?> getUserToken() async {
    String? token = GLOBAL.SP.getString(Constants.spToken);
    return token;
  }
}
