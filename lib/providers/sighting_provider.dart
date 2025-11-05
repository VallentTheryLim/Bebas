
import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/sighting.dart';
import '../data/local/sighting_dao.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class SightingProvider with ChangeNotifier {
  final SightingDao _dao = SightingDao();
  final _controller = StreamController<List<Sighting>>.broadcast();
  Stream<List<Sighting>> get stream => _controller.stream;

  List<Sighting> _cache = [];
  bool _loaded = false;
  bool get loaded => _loaded;

  String? lastError;

  Future<void> load() async {
    try {
      if (kIsWeb) {
        throw Exception('SQLite (sqflite) tidak didukung di Flutter Web. Jalankan di Android/iOS.');
      }
      _cache = await _dao.getAll();
      lastError = null;
    } catch (e) {
      lastError = e.toString();
      _cache = [];
    } finally {
      _loaded = true;
      _controller.add(List.unmodifiable(_cache));
      notifyListeners();
    }
  }

  Future<void> add(Sighting s) async {
    await _dao.insert(s);
    await load();
  }

  Future<void> remove(int id) async {
    await _dao.delete(id);
    await load();
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }
}
