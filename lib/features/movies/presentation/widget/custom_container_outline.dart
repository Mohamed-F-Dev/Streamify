import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainerOutlin extends StatelessWidget {
  final bool isSeries;
  final IconData icon;
  final String textkey;
  final String textvalue;
  const CustomContainerOutlin({
    required this.icon,
    required this.textvalue,
    required this.textkey,
    super.key,
    this.isSeries = false,
  });

  @override
  Widget build(final BuildContext context) {
    return Container(
      width: isSeries ? 75 : 85.w,
      padding: isSeries
          ? const EdgeInsets.symmetric(vertical: 7, horizontal: 0)
          : const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            icon,
            shadows: [const Shadow(color: Colors.white, blurRadius: 10)],
            size: isSeries ? 20 : null,
          ),
          Text(
            textkey,
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: isSeries ? 11 : null,
            ),
          ),
          Text(
            textvalue,
            style: Theme.of(context).textTheme.labelMedium!
                .copyWith(fontWeight: FontWeight.bold)
                .copyWith(fontSize: isSeries ? 12 : null),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

class CustomBottn extends StatelessWidget {
  final Color coloricon;
  final Color colorText;
  final String text;
  final IconData? icon;
  final void Function()? ontp;
  final Color? color;
  const CustomBottn({
    super.key,
    required this.text,
    this.icon,
    this.ontp,
    this.color,
    required this.coloricon,
    required this.colorText,
  });

  @override
  Widget build(final BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(9),
        ),
      ),
      onPressed: ontp,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: coloricon),
          const SizedBox(width: 3),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              fontWeight: FontWeight.bold,
              color: colorText,
            ),
          ),
        ],
      ),
    );
  }
}
