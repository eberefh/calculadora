part of 'history_cubit.dart';

/// Estados posibles del HistoryCubit
enum HistoryStatus {
  initial,
  loading,
  loaded,
  error;
}

/// Estado del HistoryCubit
class HistoryCubitState extends Equatable {
  const HistoryCubitState({
    this.status = HistoryStatus.initial,
    this.entries = const [],
  });

  final HistoryStatus status;
  final List<HistoryEntry> entries;

  HistoryCubitState copyWith({
    HistoryStatus? status,
    List<HistoryEntry>? entries,
  }) {
    return HistoryCubitState(
      status: status ?? this.status,
      entries: entries ?? this.entries,
    );
  }

  @override
  List<Object?> get props => [status, entries];
}
