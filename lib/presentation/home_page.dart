import 'package:flutter/material.dart';
import 'package:money_app/data/server/model/transaction.dart';
import 'package:money_app/data/server/repository/category_repository.dart';
import 'package:money_app/data/server/repository/transaction_repository.dart';
import 'package:money_app/data/server/usecase/response/get_category_response.dart';
import 'package:money_app/data/service/http_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GetCategoryResponse? listCategory;
  GetTransactionResponse? listTransactions;

  final CategoryRepository categoryRepo = CategoryRepository(HttpService());
  final TransactionRepository transactionRepo = TransactionRepository(
    HttpService(),
  );

  @override
  void initState() {
    super.initState();
    loadCategory();
    loadTransaction();
  }

  Future<void> loadCategory() async {
    final response = await categoryRepo.getAllCategory();

    setState(() {
      listCategory = response;
    });
  }

  Future<void> loadTransaction() async {
    final response = await transactionRepo.getTransaction();

    setState(() {
      listTransactions = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text("Daftar Kategori"),
            Expanded(
              child: ListView.builder(
                itemCount: listCategory?.data.length,
                itemBuilder: (context, index) {
                  return Text(listCategory!.data[index].name);
                },
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: listTransactions?.data.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Text(
                      listTransactions!.data[index].amount.toString(),
                    ),
                    title: Text(listTransactions!.data[index].categoryName),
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
