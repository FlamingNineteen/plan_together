class Event {
  Event(this.name, {required this.start, this.end, this.startBuffer, this.endBuffer, this.repeat});

  /// The optional name of the event.
  final String? name;

  /// The start time of the event.
  final DateTime start;

  /// The optional end time of the event.
  final DateTime? end;

  /// Additional duration of time affiliated with and before the event, such as transportation time.
  final Duration? startBuffer;

  /// Additional duration of time affiliated with and before the event, such as transportation time.
  final Duration? endBuffer;

  /// Specify how the event repeats, if at all.
  /// 
  /// TODO: Figure out a data type to signify repetition in events (enum or class?)
  final Object? repeat;

  // In the future, additional information like location can be added
}
