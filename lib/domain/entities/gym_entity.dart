import 'package:equatable/equatable.dart';

class AmenityEntity extends Equatable {
  final String id;
  final String name;
  final String iconUrl;

  const AmenityEntity({
    required this.id,
    required this.name,
    required this.iconUrl,
  });

  @override
  List<Object?> get props => [id, name, iconUrl];
}

class PricingEntity extends Equatable {
  final double amount;
  final String currency;
  final String period;
  final String formatted;

  const PricingEntity({
    required this.amount,
    required this.currency,
    required this.period,
    required this.formatted,
  });

  @override
  List<Object?> get props => [amount, currency, period, formatted];
}

class GymEntity extends Equatable {
  final String id;
  final String name;
  final String location;
  final String heroImageUrl;
  final double rating;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<AmenityEntity> amenities;
  final PricingEntity pricing;
  final bool isFavorite;

  const GymEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.heroImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.amenities,
    required this.pricing,
    this.isFavorite = false,
  });

  GymEntity copyWith({
    bool? descriptionExpanded,
    bool? isFavorite,
  }) {
    return GymEntity(
      id: id,
      name: name,
      location: location,
      heroImageUrl: heroImageUrl,
      rating: rating,
      reviewCount: reviewCount,
      description: description,
      descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
      amenities: amenities,
      pricing: pricing,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        location,
        heroImageUrl,
        rating,
        reviewCount,
        description,
        descriptionExpanded,
        amenities,
        pricing,
        isFavorite,
      ];
}
