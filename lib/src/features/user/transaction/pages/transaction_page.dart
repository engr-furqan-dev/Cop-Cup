import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/transaction/controller/transcation_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getUserTranscation();
    });

    super.initState();
  }

  getUserTranscation() async {
    final provider = Provider.of<TranscationController>(context, listen: false);
    await provider.getUserTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: 'Transactions',
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppLocalizations.of(context)!.recentPaymentsTitle,
                  style: textTheme(context).titleMedium?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Consumer<TranscationController>(
                    builder: (context, transaction, child) {
                  if (transaction.isUserTransactionLoading) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (transaction.userTransactionList == null) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final userTransaction = transaction.userTransactionList;

                  return ListView.builder(
                    itemCount: userTransaction.length,
                    itemBuilder: (context, index) {
                      final transaction = userTransaction[index];
                      return TransactionCard(
                        name: transaction.user.name,
                        amount: transaction.amount.toString(),
                        date: transaction.createdAt,
                        imageUrl:
                            'https://images.pexels.com/photos/1043474/pexels-photo-1043474.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
                      );
                    },
                  );
                }),
              ),
            ])));
  }
}

class TransactionCard extends StatelessWidget {
  final String name;
  final String amount;
  final String date;
  final String imageUrl;

  const TransactionCard({
    required this.name,
    required this.amount,
    required this.date,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    String formatDate(String date) {
      try {
        final parsedDate = DateTime.parse(date);
        return DateFormat('MMMM d, yyyy').format(parsedDate);
      } catch (e) {
        return date;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: colorScheme(context).onSurface.withOpacity(0.2))),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 4),
                Text(
                  amount,
                  style: textTheme(context).titleSmall?.copyWith(
                      color: colorScheme(context).primary,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 19),
            child: Text(
              formatDate(date),
              style: textTheme(context).bodySmall?.copyWith(
                  color: colorScheme(context).onSurface.withOpacity(0.5),
                  fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}
