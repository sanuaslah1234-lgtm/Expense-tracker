import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'transaction_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  final box =
  Hive.box<TransactionModel>("transactions");

  final titleController =
  TextEditingController();

  final amountController =
  TextEditingController();

  final searchController =
  TextEditingController();

  double foodBudget = 5000;

  String searchQuery = "";

  void addTransaction() {
    final title =
    titleController.text.trim();

    final amount = double.tryParse(
      amountController.text,
    );

    if (title.isEmpty ||
        amount == null ||
        amount <= 0) {
      return;
    }

    box.add(
      TransactionModel(
        title: title,
        amount: amount,
        isIncome: false,
        category: "Food",
        date: DateTime.now(),
      ),
    );

    titleController.clear();
    amountController.clear();

    Navigator.pop(context);
  }

  double get currentFoodExpense {
    double total = 0;

    for (var item in box.values) {
      if (item.category == "Food") {
        total += item.amount;
      }
    }

    return total;
  }

  double get budgetPercent {
    return currentFoodExpense /
        foodBudget;
  }

  List<TransactionModel> get filteredData {
    return box.values
        .where(
          (item) => item.title
          .toLowerCase()
          .contains(
        searchQuery.toLowerCase(),
      ),
    )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final progress = budgetPercent;

    return Scaffold(
      appBar: AppBar(
        title:
        const Text("Smart Money Tracker"),
      ),

      floatingActionButton:
      FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller:
              searchController,
              decoration:
              const InputDecoration(
                hintText:
                "Search transactions",
                prefixIcon:
                Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery =
                      value;
                });
              },
            ),

            const SizedBox(
              height: 20,
            ),

            Container(
              padding:
              const EdgeInsets
                  .all(16),
              decoration:
              BoxDecoration(
                color:
                Colors.orange,
                borderRadius:
                BorderRadius
                    .circular(
                  16,
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    "Food Budget",
                    style:
                    TextStyle(
                      color: Colors
                          .white,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  LinearProgressIndicator(
                    value: progress > 1
                        ? 1
                        : progress,
                    minHeight: 10,
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Text(
                    "₹${currentFoodExpense.toStringAsFixed(0)} / ₹5000",
                    style:
                    const TextStyle(
                      color: Colors
                          .white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value:
                      currentFoodExpense,
                      title:
                      "Food",
                    ),
                    PieChartSectionData(
                      value: 3000,
                      title:
                      "Bills",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Expanded(
              child:
              ValueListenableBuilder(
                valueListenable:
                box.listenable(),
                builder: (
                    context,
                    value,
                    child,
                    ) {
                  return ListView
                      .builder(
                    itemCount:
                    filteredData
                        .length,
                    itemBuilder:
                        (
                        context,
                        index,
                        ) {
                      final item =
                      filteredData[
                      index];

                      return Card(
                        child:
                        ListTile(
                          title:
                          Text(
                            item
                                .title,
                          ),
                          subtitle:
                          Text(
                            item
                                .category,
                          ),
                          trailing:
                          Text(
                            "₹${item.amount}",
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showAddDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding:
          const EdgeInsets
              .all(20),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              TextField(
                controller:
                titleController,
                decoration:
                const InputDecoration(
                  labelText:
                  "Title",
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              TextField(
                controller:
                amountController,
                keyboardType:
                TextInputType
                    .number,
                decoration:
                const InputDecoration(
                  labelText:
                  "Amount",
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              ElevatedButton(
                onPressed:
                addTransaction,
                child:
                const Text(
                  "Add",
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}