import 'package:scaner/core/models/scan_result.dart';

abstract class HistoryState {
  const HistoryState();
}

class HistoryInitial extends HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<Scan> scans;

  const HistoryLoaded(this.scans);
}

class HistoryError extends HistoryState {
  final String message;

  const HistoryError(this.message);
}
