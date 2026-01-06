import 'package:meta/meta.dart';
import 'dart:convert';

import 'package:moneyapp2/data/model/transactions.dart';

class GetAllTransactionResponse {
  final String status;
  final String message;
  final List<Transactions> data;

  GetAllTransactionResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  GetAllTransactionResponse copyWith({
    String? status,
    String? message,
    List<Transactions>? data,
  }) => GetAllTransactionResponse(
    status: status ?? this.status,
    message: message ?? this.message,
    data: data ?? this.data,
  );

  factory GetAllTransactionResponse.fromJson(String str) =>
      GetAllTransactionResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory GetAllTransactionResponse.fromMap(Map<String, dynamic> json) =>
      GetAllTransactionResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"] is List
            ? List<Transactions>.from(
                (json["data"] as List).map((x) => Transactions.fromMap(x)),
              )
            : json["data"] is Map
                ? [Transactions.fromMap(json["data"] as Map<String, dynamic>)]
                : [],
      );

  Map<String, dynamic> toMap() => {
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toMap())),
  };
}

class Transactions {
  final int id;
  final String categoryName;
  final String categoryType;
  final int amount;
  final DateTime transactionDate;
  final String note;
  final dynamic image;
  final DateTime createdAt;
  final DateTime updatedAt;

  Transactions({
    required this.id,
    required this.categoryName,
    required this.categoryType,
    required this.amount,
    required this.transactionDate,
    required this.note,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  Transactions copyWith({
    int? id,
    String? categoryName,
    String? categoryType,
    int? amount,
    DateTime? transactionDate,
    String? note,
    dynamic image,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Transactions(
    id: id ?? this.id,
    categoryName: categoryName ?? this.categoryName,
    categoryType: categoryType ?? this.categoryType,
    amount: amount ?? this.amount,
    transactionDate: transactionDate ?? this.transactionDate,
    note: note ?? this.note,
    image: image ?? this.image,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory Transactions.fromJson(String str) =>
      Transactions.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Transactions.fromMap(Map<String, dynamic> json) => Transactions(
    id: json["id"],
    categoryName: json["category_name"],
    categoryType: json["category_type"],
    amount: json["amount"],
    transactionDate: DateTime.parse(json["transaction_date"]),
    note: json["note"],
    image: json["image"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "category_name": categoryName,
    "category_type": categoryType,
    "amount": amount,
    "transaction_date":
        "${transactionDate.year.toString().padLeft(4, '0')}-${transactionDate.month.toString().padLeft(2, '0')}-${transactionDate.day.toString().padLeft(2, '0')}",
    "note": note,
    "image": image,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
