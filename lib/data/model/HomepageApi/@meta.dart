class MetaData {
  final int? serverTime;
  final String? serverTimezone;
  final int? apiVersion;
  final String? executionTime;

  MetaData({
    this.serverTime,
    this.serverTimezone,
    this.apiVersion,
    this.executionTime,
  });

  factory MetaData.fromJson(Map<String, dynamic> json) {
    return MetaData(
      serverTime: json['server_time'],
      serverTimezone: json['server_timezone'],
      apiVersion: json['api_version'],
      executionTime: json['execution_time'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'server_time': serverTime,
      'server_timezone': serverTimezone,
      'api_version': apiVersion,
      'execution_time': executionTime,
    };
  }
}
