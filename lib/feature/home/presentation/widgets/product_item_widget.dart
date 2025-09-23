import 'package:cached_network_image/cached_network_image.dart';
import 'package:cartizy_app/feature/home/domain/entities/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({
    super.key,
    required this.product,
    this.onTap,
    this.addToFavorite,
  });
  final void Function()? onTap;
  final void Function()? addToFavorite;
  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        Stack(
          children: [
            CachedNetworkImage(
              imageUrl: product.images?[0] ?? imageTest,
              placeholder: (context, url) =>  Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => Icon(Icons.error),
              height: 238,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
            Positioned(
              top: 5,
              right: 5,
              child: SvgPicture.asset(
                'assets/icons/icon-favourite.svg',
                height: 25,
                width: 25,
                color: Colors.black,
              ),
            ),
          ],
        ),
        Text(
          product.title ?? "T_shirt overSize",
          style: TextStyle(
            color: Color(0xff212121),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          "EGP ${product.price}",
          style: TextStyle(
            color: Color(0xff212121),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );

  }
}
const imageTest =
    "https://images.unsplash.com/photo-1531297484001-80022131f5a1?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1170&q=80";