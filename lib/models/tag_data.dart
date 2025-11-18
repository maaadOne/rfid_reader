class TagData {
  final String epc;
  final int rssi;
  final String timestamp;

  TagData({required this.epc, required this.rssi, required this.timestamp});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TagData && runtimeType == other.runtimeType && epc == other.epc;

  @override
  int get hashCode => epc.hashCode;
}
