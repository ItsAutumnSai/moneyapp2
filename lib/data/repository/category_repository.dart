import 'package:moneyapp2/data/service/httpservice.dart';
import 'package:moneyapp2/data/usecase/response/GetAllCategoryResponse.dart';
// import 'package:http/http.dart';

class CategoryRepository {
  final HttpService httpService;
  CategoryRepository(this.httpService);
  Future<GetAllCategoryResponse> getAllCategory() async {
    final response = await httpService.getRequest('categories', {});
    if (response.statusCode == 200) {
      final responseData = GetAllCategoryResponse.fromJson(response.body);
      return responseData;
    } else {
      final errorResponse = GetAllCategoryResponse.fromJson(response.body);
      return errorResponse;
    }
  }
}
