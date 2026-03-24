import 'package:json_annotation/json_annotation.dart';

part 'joke_response.g.dart';

@JsonSerializable()
class JokeResponse {
  final String? setup;
  final String? punchline;

  const JokeResponse({this.setup, this.punchline});

  factory JokeResponse.fromJson(Map<String, dynamic> json) =>
      _$JokeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$JokeResponseToJson(this);

  JokeResponse copyWith({String? setup, String? punchline}) => JokeResponse(
        setup: setup ?? this.setup,
        punchline: punchline ?? this.punchline,
      );
}
