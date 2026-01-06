import 'package:moneyapp2/data/model/transactions.dart';
import 'package:moneyapp2/data/service/httpservice.dart';
import 'package:moneyapp2/data/usecase/request/add_transaction_request.dart';
import 'package:moneyapp2/data/usecase/response/GetAllCategoryResponse.dart';
import 'package:moneyapp2/data/usecase/response/GetAllTransactionResponse.dart';
import 'package:moneyapp2/data/usecase/response/GetIncomeResponse.dart';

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

  Future<GetAllTransactionResponse> createTransaction({
    AddTransactionRequest? request,
  }) async {
    try {
      // Jika ada image, gunakan postWithFile
      // if (request!.image != null) {
      final response = await httpService.postWithFile(
        'transactions',
        request!.toMap(),
        request.image,
        'image',
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        final responseData = GetAllTransactionResponse.fromJson(response.body);
        return responseData;
      } else {
        final errorResponse = GetAllTransactionResponse.fromJson(response.body);
        return errorResponse;
      }
    } catch (e) {
      throw Exception('Error creating transaction: $e');
    }
  }

  Future<GetIncomeResponse> getIncome() async {
    final response = await httpService.getRequest('transactions/income', {});
    if (response.statusCode == 200) {
      return GetIncomeResponse.fromJson(response.body);
    } else {
      return GetIncomeResponse.fromJson(response.body);
    }
  }
}
