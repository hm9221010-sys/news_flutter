import 'source.dart';

class SourceResponse {
  String? status;
  List<Source>? sources;
  String? code;
  String? message;

  SourceResponse({
    this.status,
    this.sources,
    this.code,
    this.message,
  });

  SourceResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];

    if (json['sources'] != null) {
      sources = [];

      json['sources'].forEach((v) {
        sources!.add(Source.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};

    map['status'] = status;
    map['code'] = code;
    map['message'] = message;

    if (sources != null) {
      map['sources'] =
          sources!.map((Source v) => v.toJson()).toList();
    }

    return map;
  }
}