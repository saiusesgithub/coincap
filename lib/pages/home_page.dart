import 'dart:convert';

import 'package:coincap/pages/details_page.dart';
import 'package:coincap/services/http_service.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double? deviceHeight, deviceWidth;
  HttpService? http;
  String? selectedCoin = "bitcoin";

  @override
  void initState() {
    super.initState();
    http = GetIt.instance.get<HttpService>();
  }

  @override
  Widget build(BuildContext context) {
    deviceHeight = MediaQuery.of(context).size.height;
    deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [_selectedCoinDropdown(), dataWidgets()],
          ),
        ),
      ),
    );
  }

  Widget _selectedCoinDropdown() {
    List<String> coins = ['bitcoin', 'ethereum', 'cardano', 'tether', 'ripple'];
    List<DropdownMenuItem<String>> items = coins
        .map(
          (e) => DropdownMenuItem(
            value: e,
            child: Text(
              e,
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        )
        .toList();
    return DropdownButton(
      dropdownColor: Colors.deepPurple[600],
      iconSize: 30,
      icon: Icon(Icons.arrow_drop_down_sharp, color: Colors.white),
      underline: Container(),
      value: selectedCoin,
      items: items,
      onChanged: (value) {
        setState(() {
          selectedCoin = value;
        });
      },
    );
  }

  Widget dataWidgets() {
    return FutureBuilder(
      future: http!.get("/coins/$selectedCoin"),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasData) {
          Map data = jsonDecode(snapshot.data.toString());
          num usdPrice = data["market_data"]["current_price"]["usd"];
          num change24h = data["market_data"]["price_change_percentage_24h"];
          String imageUrl = data['image']['large'];
          String description = data['description']['en'];
          Map exchangeRates = data['market_data']['current_price'];
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onDoubleTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext _context) {
                        return DetailsPage(exchangeRates: exchangeRates);
                      },
                    ),
                  );
                },
                child: coinImageWidget(imageUrl),
              ),
              currentPriceWidget(usdPrice),
              percentageChangeWidget(change24h),
              descriptionCardWidget(description),
            ],
          );
        } else {
          return Center(child: CircularProgressIndicator(color: Colors.white));
        }
      },
    );
  }

  Widget currentPriceWidget(num _rate) {
    return Text(
      "${_rate.toStringAsFixed(2)} USD",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w300,
        fontSize: 30,
      ),
    );
  }

  Widget percentageChangeWidget(num _change) {
    return Text(
      "${_change.toStringAsFixed(5)} %",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w300,
        fontSize: 15,
      ),
    );
  }

  Widget coinImageWidget(String _imageUrl) {
    return Container(
      margin: EdgeInsets.all(15),
      height: deviceHeight! * 0.15,
      width: deviceWidth! * 0.15,
      decoration: BoxDecoration(
        image: DecorationImage(image: NetworkImage(_imageUrl)),
      ),
    );
  }

  Widget descriptionCardWidget(String _description) {
    return Container(
      height: deviceHeight! * 0.45,
      width: deviceWidth! * 0.90,
      margin: EdgeInsets.symmetric(vertical: deviceHeight! * 0.05),
      padding: EdgeInsets.symmetric(
        vertical: deviceHeight! * 0.01,
        horizontal: deviceHeight! * 0.01,
      ),
      child: Text(_description, style: TextStyle(color: Colors.white)),
    );
  }
}
