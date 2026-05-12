import 'package:flutter/material.dart';

import 'package:saferent/core/theme/saferent_colors.dart';

import 'package:saferent/features/listings/domain/entities/listing_entity.dart';

import 'package:cached_network_image/cached_network_image.dart';

class ListingCard extends StatelessWidget {

  final ListingEntity listing;

  final VoidCallback? onTap;

  final VoidCallback? onFavoriteTap;

  final bool isFavorited;


  const ListingCard({

    super.key,

    required this.listing,

    this.onTap,

    this.onFavoriteTap,

    this.isFavorited = false,

  });


  @override

  Widget build(BuildContext context) {

    final colors = Theme.of(context).extension<SafeRentColors>()!;

    final firstImage = listing.images?.isNotEmpty == true ? listing.images!.first.url : null;


    return GestureDetector(

      onTap: onTap,

      child: Container(

        decoration: BoxDecoration(

          color: Colors.white, // Fondo blanco para un look más limpio y moderno

          borderRadius: BorderRadius.circular(12), // Bordes un poco más sutiles

          boxShadow: [

            BoxShadow(

              color: Colors.black.withValues(alpha: 0.08), // Sombra más elegante

              blurRadius: 10,

              offset: const Offset(0, 4),

            ),

          ],

        ),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // SECCIÓN DE IMAGEN

            Stack(

              children: [

                AspectRatio(

                  aspectRatio: 4 / 3, // O 1.0 si prefieres imágenes cuadradas

                  child: ClipRRect(

                    // Solo redondeamos la parte superior de la imagen

                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),

                    child: firstImage != null

                        ? CachedNetworkImage(

                            imageUrl: firstImage,

                            fit: BoxFit.cover,

                            placeholder: (context, url) => Container(

                              color: colors.rose100, // Un color de fondo suave mientras carga

                              child: Center(

                                child: CircularProgressIndicator(

                                  color: colors.rose400,

                                  strokeWidth: 2,

                                ),

                              ),

                            ),

                            errorWidget: (context, url, error) => _buildPlaceholder(colors),

                          )

                        : _buildPlaceholder(colors),

                  ),

                ),

                // BOTÓN DE FAVORITO MEJORADO

                Positioned(

                  top: 8,

                  right: 8,

                  child: GestureDetector(

                    onTap: onFavoriteTap,

                    child: Container(

                      padding: const EdgeInsets.all(6),

                      decoration: BoxDecoration(

                        color: Colors.white.withValues(alpha: 0.9), // Fondo para contraste

                        shape: BoxShape.circle,

                        boxShadow: [

                          BoxShadow(

                            color: Colors.black.withValues(alpha: 0.1),

                            blurRadius: 4,

                            offset: const Offset(0, 2),

                          )

                        ]

                      ),

                      child: Icon(

                        isFavorited ? Icons.favorite : Icons.favorite_border,

                        color: isFavorited ? colors.rose600 : Colors.grey[400],

                        size: 20, // Un poco más compacto

                      ),

                    ),

                  ),

                ),

              ],

            ),

            

            // SECCIÓN DE TEXTO (CONTENIDO)

            Expanded(

              child: Padding(

                padding: const EdgeInsets.all(12),

                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    // Título

                    Text(

                      listing.title,

                      style: const TextStyle(

                        fontFamily: 'Plus Jakarta Sans',

                        fontWeight: FontWeight.w700, // Un poco más de peso

                        fontSize: 14,

                        height: 1.2,

                      ),

                      maxLines: 2,

                      overflow: TextOverflow.ellipsis,

                    ),

                    const SizedBox(height: 6),

                    

                    // Ubicación

                    Row(

                      children: [

                        Icon(Icons.location_on, size: 14, color: colors.rose400), // Icono con color de acento

                        const SizedBox(width: 4),

                        Expanded(

                          child: Text(

                            listing.locationCity,

                            style: TextStyle(

                              fontSize: 12,

                              color: Colors.grey[600], // Gris estándar para mejor lectura

                              fontWeight: FontWeight.w500,

                            ),

                            maxLines: 1,

                            overflow: TextOverflow.ellipsis,

                          ),

                        ),

                      ],

                    ),

                    

                    const Spacer(), // Empuja el precio y el badge hacia abajo

                    

                    // Precio y Condición

                    Row(

                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      crossAxisAlignment: CrossAxisAlignment.end,

                      children: [

                        Expanded(

                          child: Column(

                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Text(

                                '\$${listing.dailyPrice}',

                                style: TextStyle(

                                  fontWeight: FontWeight.w800,

                                  fontSize: 16,

                                  color: Colors.grey[900],

                                ),

                                overflow: TextOverflow.ellipsis,

                              ),

                              Text(

                                '/día',

                                style: TextStyle(

                                  fontSize: 11,

                                  color: Colors.grey[500],

                                ),

                              ),

                            ],

                          ),

                        ),

                        const SizedBox(width: 8),

                        // ¡Aquí usamos el Widget que ya habías creado!

                        _ConditionBadge(condition: listing.condition), 

                      ],

                    ),

                  ],

                ),

              ),

            ),

          ],

        ),

      ),

    );

  }


  Widget _buildPlaceholder(SafeRentColors colors) {

    return Container(

      color: colors.rose500, // Un tono mucho más suave que el rose100

      child: Center(

        child: Icon(Icons.inventory_2_rounded, color: colors.rose300, size: 36),

      ),

    );

  }

}

class _ConditionBadge extends StatelessWidget {
  final ListingCondition condition;

  const _ConditionBadge({required this.condition});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    Color badgeColor;
    
    switch (condition) {
      case ListingCondition.new_:
        badgeColor = colors.rose600;
        break;
      case ListingCondition.likeNew:
        badgeColor = colors.rose500;
        break;
      case ListingCondition.good:
        badgeColor = colors.rose400;
        break;
      case ListingCondition.fair:
        badgeColor = colors.rose700;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        condition.label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
