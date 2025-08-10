import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final Map exchangeRates;
  const DetailsPage({super.key, required this.exchangeRates});

  @override
  Widget build(BuildContext context) {
    List currencies = exchangeRates.keys.toList();
    List rates = exchangeRates.values.toList();
    return Scaffold(
      body: SafeArea(
        child: ListView.builder(
          itemCount: currencies.length,
          itemBuilder: (_context, _index) {
            String currency = currencies[_index].toString().toUpperCase();
            String rate = rates[_index].toString();
            return ListTile(
              title: Text(
                "$currency: $rate",
                style: TextStyle(color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }
}
