import 'package:flutter/material.dart';
import 'package:moneyapp2/data/repository/category_repository.dart';
import 'package:moneyapp2/data/repository/transaction_repository.dart';
import 'package:moneyapp2/data/service/httpservice.dart';
import 'package:moneyapp2/data/usecase/response/GetAllCategoryResponse.dart';
import 'package:moneyapp2/data/usecase/response/GetAllTransactionResponse.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  GetAllCategoryResponse? listCategoryResponse;
  final categoryRepo = CategoryRepository(HttpService());
  GetAllTransactionResponse? listTransactionResponse;
  final transactionRepo = TransactionRepository(HttpService());

  Future<void> loadCategory() async {
    final response = await categoryRepo.getAllCategory();
    final responsetr = await transactionRepo.getAllTransactions();
    setState(() {
      listCategoryResponse = response;
      listTransactionResponse = responsetr;
    });
  }

  @override
  void initState() {
    super.initState();
    loadCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text("Daftar Category"),
            Expanded(
              child: ListView.builder(
                itemCount: listCategoryResponse?.data.length ?? 0,
                itemBuilder: (context, index) {
                  return Text(listCategoryResponse!.data[index].name);
                },
              ),
            ),
            Text("Daftar Transaction"),
            Expanded(
              child: ListView.builder(
                itemCount: listTransactionResponse?.data.length ?? 0,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Text(
                      listTransactionResponse!.data[index].amount.toString(),
                    ),
                    title: Text(
                      listTransactionResponse!.data[index].categoryName
                          .toString(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
