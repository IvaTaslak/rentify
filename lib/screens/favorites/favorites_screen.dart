import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rentify/providers/auth_provider.dart';
import 'package:rentify/providers/property_provider.dart';
import 'package:rentify/utils/app_colors.dart';
import 'package:rentify/widgets/property_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    final provider = context.watch<PropertyProvider>();

    if (user == null) {
      return const SizedBox.shrink();
    }

    final favorites = provider.favoriteProperties(user.id);

    if (favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 80, color: AppColors.primary),

            SizedBox(height: 20),

            Text(
              'No favorites yet',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 8),

            Text('Save properties you love here.'),
          ],
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 550),
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: favorites.length,

          itemBuilder: (context, index) {
            final property = favorites[index];

            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: PropertyCard(
                property: property,
                isFavorite: true,

                onFavoritePressed: () {
                  context.read<PropertyProvider>().toggleFavorite(
                    user.id,
                    property.id,
                  );
                },

                onTap: () {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(property.title)));
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
