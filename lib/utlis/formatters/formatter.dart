import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EFormatter{
  EFormatter._();

  static String formatDate(DateTime? date){
    date ??= DateTime.now();
    return DateFormat('dd-MM-yyyy').format(date);
  }

  static String formatCurrency(double amount){
    return NumberFormat.currency(locale: 'in-IN', symbol: '₹').format(amount);
  }

  // static String formatPhoneNumber(String phoneNumber){
  //   if(phoneNumber.length == 10){
  //     return
  //   }
  //
  //   return phoneNumber;
  // }
}