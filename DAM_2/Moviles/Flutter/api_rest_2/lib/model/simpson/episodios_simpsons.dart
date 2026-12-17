import 'dart:convert';

EpisodiosSimpsons episodiosSimpsonsFromJson(String str) =>
    EpisodiosSimpsons.fromJson(json.decode(str));

String episodiosSimpsonsToJson(EpisodiosSimpsons data) =>
    json.encode(data.toJson());

class EpisodiosSimpsons {
  final int count;
  final String? next;
  final String? prev;
  final int pages;
  final List<EpisodioResult> results;

  EpisodiosSimpsons({
    required this.count,
    this.next,
    this.prev,
    required this.pages,
    required this.results,
  });

  factory EpisodiosSimpsons.fromJson(Map<String, dynamic> json) =>
      EpisodiosSimpsons(
        count: json["count"] ?? 0,
        next: json["next"],
        prev: json["prev"],
        pages: json["pages"] ?? 1,
        results: json["results"] == null
            ? []
            : List<EpisodioResult>.from(
                json["results"].map((x) => EpisodioResult.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "next": next,
        "prev": prev,
        "pages": pages,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
      };
}

class EpisodioResult {
  final int id;
  final DateTime? airdate;
  final int episodeNumber;
  final String imagePath;
  final String name;
  final int season;
  final String synopsis;

  EpisodioResult({
    required this.id,
    this.airdate,
    required this.episodeNumber,
    required this.imagePath,
    required this.name,
    required this.season,
    required this.synopsis,
  });

  factory EpisodioResult.fromJson(Map<String, dynamic> json) => EpisodioResult(
        id: json["id"],
        airdate: json["airdate"] == null || json["airdate"].toString().isEmpty
            ? null
            : DateTime.tryParse(json["airdate"]),
        episodeNumber: json["episode_number"] ?? 0,
        imagePath: json["image_path"] ?? '',
        name: json["name"] ?? 'Sin título',
        season: json["season"] ?? 0,
        synopsis: json["synopsis"] ?? 'Sin sinopsis',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "airdate": airdate == null
            ? null
            : "${airdate!.year.toString().padLeft(4, '0')}-${airdate!.month.toString().padLeft(2, '0')}-${airdate!.day.toString().padLeft(2, '0')}",
        "episode_number": episodeNumber,
        "image_path": imagePath,
        "name": name,
        "season": season,
        "synopsis": synopsis,
      };
}
