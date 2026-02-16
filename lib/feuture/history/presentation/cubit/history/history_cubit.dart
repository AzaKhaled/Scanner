import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/network/database/scan_database.dart';
import 'package:scaner/feuture/history/presentation/cubit/history/history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final ScanDatabase _database = ScanDatabase();

  HistoryCubit() : super(HistoryInitial());
  // ignore: strict_top_level_inference
  static HistoryCubit get(BuildContext context) => BlocProvider.of(context);

  Future<void> loadHistory() async {
    emit(HistoryLoading());
    try {
      final scans = await _database.getAllScans();
      emit(HistoryLoaded(scans));
    } catch (e) {
      emit(HistoryError('Failed to load history: $e'));
    }
  }

  Future<void> deleteScan(String id) async {
    try {
      await _database.deleteScan(id);
      loadHistory(); // Reload after deletion
    } catch (e) {
      emit(HistoryError('Failed to delete scan: $e'));
    }
  }

  Future<void> clearHistory() async {
    try {
      await _database.clearAll();
      emit(const HistoryLoaded([]));
    } catch (e) {
      emit(HistoryError('Failed to clear history: $e'));
    }
  }
}
