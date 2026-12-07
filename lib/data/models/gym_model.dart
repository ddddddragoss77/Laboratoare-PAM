import '../../domain/entities/gym_entity.dart';

class AmenityModel extends AmenityEntity {
  const AmenityModel({
    required super.id,
    required super.name,
    required super.iconUrl,
  });

  factory AmenityModel.fromJson(Map<String, dynamic> json) {
    return AmenityModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      iconUrl: json['iconUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'iconUrl': iconUrl,
    };
  }
}

class PricingModel extends PricingEntity {
  const PricingModel({
    required super.amount,
    required super.currency,
    required super.period,
    required super.formatted,
  });

  factory PricingModel.fromJson(Map<String, dynamic> json) {
    return PricingModel(
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] ?? '',
      period: json['period'] ?? '',
      formatted: json['formatted'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currency': currency,
      'period': period,
      'formatted': formatted,
    };
  }
}

class GymModel extends GymEntity {
  const GymModel({
    required super.id,
    required super.name,
    required super.location,
    required super.heroImageUrl,
    required super.rating,
    required super.reviewCount,
    required super.description,
    required super.descriptionExpanded,
    required List<AmenityModel> super.amenities,
    required PricingModel super.pricing,
    super.isFavorite,
  });

  factory GymModel.fromJson(Map<String, dynamic> json) {
    final amenitiesJson = json['amenities'] as List<dynamic>? ?? [];
    return GymModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      heroImageUrl: json['heroImageUrl'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] ?? 0,
      description: json['description'] ?? '',
      descriptionExpanded: json['descriptionExpanded'] ?? false,
      amenities: amenitiesJson.map((e) => AmenityModel.fromJson(e)).toList(),
      pricing: PricingModel.fromJson(json['pricing'] ?? {}),
      isFavorite: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'heroImageUrl': heroImageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'description': description,
      'descriptionExpanded': descriptionExpanded,
      'amenities': amenities.map((e) => (e as AmenityModel).toJson()).toList(),
      'pricing': (pricing as PricingModel).toJson(),
    };
  }
}
