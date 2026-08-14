import 'package:flutter/material.dart';

class NfcCard {
  final String id;
  String name;
  String note;
  String tag; // Nhãn, vd: "Công ty", "Cá nhân"
  final String type; // vd: MIFARE Classic 1K
  final String uid;
  final int sizeBytes;
  Color color;
  final DateTime createdAt;
  DateTime updatedAt;

  NfcCard({
    required this.id,
    required this.name,
    this.note = '',
    this.tag = '',
    required this.type,
    required this.uid,
    required this.sizeBytes,
    required this.color,
    required this.createdAt,
    required this.updatedAt,
  });

  NfcCard copyWith({
    String? name,
    String? note,
    String? tag,
    Color? color,
  }) {
    return NfcCard(
      id: id,
      name: name ?? this.name,
      note: note ?? this.note,
      tag: tag ?? this.tag,
      type: type,
      uid: uid,
      sizeBytes: sizeBytes,
      color: color ?? this.color,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
