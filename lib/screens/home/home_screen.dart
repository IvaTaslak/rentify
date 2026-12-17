import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rentify/models/property.dart';
import 'package:rentify/providers/auth_provider.dart';
import 'package:rentify/providers/property_provider.dart';
import 'package:rentify/utils/app_colors.dart';
import 'package:rentify/widgets/property_card.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onSearch;

  const HomeScreen({super.key, required this.onSearch});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PropertyType? _selectedType;

  Widget _categoryChip(String label, PropertyType? type) {
    return ChoiceChip(
      label: Text(label),
      selected: _selectedType == type,
      selectedColor: AppColors.accent,
      showCheckmark: false,
      onSelected: (selected) {
        setState(() {
          _selectedType = type;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    final propertyProvider = context.watch<PropertyProvider>();

    if (user == null) {
      return const SizedBox.shrink();
    }

    final properties = propertyProvider.availableProperties
        .where(
          (property) => _selectedType == null || property.type == _selectedType,
        )
        .toList();

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 550),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Hello, ${user.firstName}!',
                style: Theme.of(context).textTheme.headlineLarge,
              ),

              const SizedBox(height: 6),

              const Text(
                'Find a place to call home.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
              ),

              const SizedBox(height: 24),

              // Search button
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: widget.onSearch,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: AppColors.textSecondary),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Search properties...',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                      Icon(Icons.tune, color: AppColors.primary),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _categoryChip('All', null),

                    const SizedBox(width: 8),

                    _categoryChip('Apartment', PropertyType.apartment),

                    const SizedBox(width: 8),

                    _categoryChip('House', PropertyType.house),

                    const SizedBox(width: 8),

                    _categoryChip('Studio', PropertyType.studio),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Available properties',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  Text(
                    '${properties.length} results',
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              if (properties.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: Text('No properties found.')),
                ),

              // Property cards
              ...properties.map(
                (property) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: PropertyCard(
                    property: property,

                    isFavorite: propertyProvider.isFavorite(
                      user.id,
                      property.id,
                    ),

                    onFavoritePressed: () {
                      context.read<PropertyProvider>().toggleFavorite(
                        user.id,
                        property.id,
                      );
                    },

                    onTap: () {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(property.title)));
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
