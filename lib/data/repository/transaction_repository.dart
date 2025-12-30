import 'package:moneyapp2/data/model/transactions.dart';
import 'package:moneyapp2/data/service/httpservice.dart';
import 'package:moneyapp2/data/usecase/response/GetAllCategoryResponse.dart';
import 'package:moneyapp2/data/usecase/response/GetAllTransactionResponse.dart';

class TransactionRepository {
  final HttpService httpService;

  TransactionRepository(this.httpService);

  Future<GetAllTransactionResponse> getAllTransactions() async {
    final response = await httpService.getRequest('transactions', {});
    if (response.statusCode == 200) {
      final responseData = GetAllTransactionResponse.fromJson(response.body);
      return responseData;
    } else {
      final errorResponse = GetAllTransactionResponse.fromJson(response.body);
      return errorResponse;
    }
  }
}
