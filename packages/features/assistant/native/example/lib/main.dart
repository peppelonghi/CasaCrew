import 'package:flutter/material.dart';

/// App minima: serve a JNIgen per leggere le dipendenze Gradle del plugin
/// (tool/jnigen.dart). La prova vera è nella schermata debug di Casacrew.
void main() => runApp(
  const MaterialApp(
    home: Scaffold(body: Center(child: Text('casacrew_on_device_ai'))),
  ),
);
