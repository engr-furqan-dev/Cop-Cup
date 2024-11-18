import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/profile/model/transaction_model.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Transaction> transactions = [
      Transaction(
        name: 'Virginia',
        amount: 'Rs 2340,00',
        date: '03 Oct 2024, 04:30',
        imageUrl:
            'https://media.istockphoto.com/id/1392528328/photo/portrait-of-smiling-handsome-man-in-white-t-shirt-standing-with-crossed-arms.jpg?s=612x612&w=0&k=20&c=6vUtfKvHhNsK9kdNWb7EJlksBDhBBok1bNjNRULsAYs=',
      ),
      Transaction(
        name: 'John D. Doe',
        amount: 'Rs 1850,00',
        date: '04 Oct 2024, 10:15',
        imageUrl:
            'https://media.istockphoto.com/id/613557584/photo/portrait-of-a-beautifull-smiling-man.jpg?s=612x612&w=0&k=20&c=hkCg5CrmTKOApePbPOyo1U9GexEfIJOJqoLXJIvcN8E=',
      ),
      Transaction(
        name: 'Jane S. Smith',
        amount: 'Rs 2100,00',
        date: '05 Oct 2024, 11:00',
        imageUrl:
            'https://img.freepik.com/free-photo/stylish-handsome-indian-man-tshirt-pastel-wall_496169-1571.jpg',
      ),
      Transaction(
        name: 'Albert T. Brown',
        amount: 'Rs 2650,00',
        date: '06 Oct 2024, 09:45',
        imageUrl:
            'https://www.shutterstock.com/image-photo/handsome-smiling-young-man-folded-260nw-2069457431.jpg',
      ),
    ];

    return Scaffold(
        appBar: CustomAppBar(
          title: AppLocalizations.of(context)!.transactionOption,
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
                child: ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = transactions[index];
                    return TransactionCard(
                      name: transaction.name,
                      amount: transaction.amount,
                      date: transaction.date,
                      imageUrl: transaction.imageUrl,
                    );
                  },
                ),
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
              date,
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
