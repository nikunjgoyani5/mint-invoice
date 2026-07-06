class TemplateImagesResponse {
  final String? message;
  final List<TemplateImage>? data;

  TemplateImagesResponse({
    this.message,
    this.data,
  });

  factory TemplateImagesResponse.fromJson(Map<String, dynamic> json) =>
      TemplateImagesResponse(
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<TemplateImage>.from(json['data']!.map((x) => TemplateImage.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class TemplateImage {
  final String? id;
  final String? name;
  final String? htmlTemplate;
  final String? previewImage;
  final List<dynamic>? placeholders;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TemplateImage({
    this.id,
    this.name,
    this.htmlTemplate,
    this.previewImage,
    this.placeholders,
    this.createdAt,
    this.updatedAt,
  });

  factory TemplateImage.fromJson(Map<String, dynamic> json) => TemplateImage(
        id: json['_id'],
        name: json['name'],
        htmlTemplate: json['htmlTemplate'],
        previewImage: json['previewImage'],
        placeholders: json['placeholders'] == null
            ? []
            : List<dynamic>.from(json['placeholders']!.map((x) => x)),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'htmlTemplate': htmlTemplate,
        'previewImage': previewImage,
        'placeholders': placeholders == null
            ? []
            : List<dynamic>.from(placeholders!.map((x) => x)),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
