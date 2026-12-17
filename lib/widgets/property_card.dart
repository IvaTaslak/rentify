import 'package:flutter/material.dart';
import 'package:rentify/models/property.dart';
import 'package:rentify/utils/app_colors.dart';
import 'package:rentify/widgets/favorite_button.dart';
import 'package:rentify/widgets/property_info_item.dart';
import 'package:rentify/widgets/property_photo.dart';

class PropertyCard extends StatelessWidget {
  final Property property;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;
  final VoidCallback onTap;

  const PropertyCard({
    super.key,
    required this.property,
    required this.isFavorite,
    required this.onFavoritePressed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      elevation: 2,
      shadowColor: Colors.black12,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fotografija i dugme za omiljene
            Stack(
              children: [
                SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: PropertyPhoto(
                    imagePath: property.images.isNotEmpty
                        ? property.images.first
                        : null,
                  ),
                ),

                Positioned(
                  top: 12,
                  right: 12,
                  child: FavoriteButton(
                    isFavorite: isFavorite,
                    onPressed: onFavoritePressed,
                  ),
                ),

                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'For rent',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),

            // Informacije o nekretnini
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '€${property.price.toStringAsFixed(0)} / month',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    property.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 17,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${property.city}, ${property.address}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),
                  const Divider(),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      PropertyInfoItem(
                        icon: Icons.bed_outlined,
                        text: '${property.bedrooms} Beds',
                      ),
                      PropertyInfoItem(
                        icon: Icons.bathtub_outlined,
                        text: '${property.bathrooms} Bath',
                      ),
                      PropertyInfoItem(
                        icon: Icons.square_foot,
                        text: '${property.area.toStringAsFixed(0)} m²',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
