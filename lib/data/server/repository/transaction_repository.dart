import 'package:money_app/data/server/model/transaction.dart';
import 'package:money_app/data/service/http_service.dart';

class TransactionRepository {
  final HttpService httpService;

  TransactionRepository(this.httpService);

  Future<GetTransactionResponse> getTransaction() async {
    final response = await httpService.get('transactions');

    if (response.statusCode == 200) {
      final responseData = GetTransactionResponse.fromJson(response.body);
      return responseData;
    } else {
      final errorResponse = GetTransactionResponse.fromJson(response.body);
      return errorResponse;
    }
  }
}
