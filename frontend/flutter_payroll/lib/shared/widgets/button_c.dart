import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constant/colors.dart';

enum Variants { solid, outline }

class LogOutButton extends StatelessWidget {
  const LogOutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
        backgroundColor: Colors.red,
        child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(
              Icons.logout,
              color: Colors.white,
            )));
  }
}

class PrimaryButton extends StatefulWidget {
  final Function()? onTap;
  final IconData? icon;
  final String? title;
  final double? height;
  final double? width;
  final Color? color;
  @Deprecated("do not use")
  final bool hasIcon;
  final FocusNode? focusNode;
  final Variants variant;

  const PrimaryButton(
      {super.key,
      this.onTap,
      this.title,
      this.icon,
      this.height,
      this.width,
      this.hasIcon = false,
      this.color,
      this.focusNode,
      this.variant = Variants.solid});

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  @override
  Widget build(BuildContext context) {
    var x = MediaQuery.of(context).size.width;
    return ElevatedButton(
      focusNode: widget.focusNode,
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        backgroundColor: WidgetStateProperty.all<Color>(
            widget.variant == Variants.solid
                ? widget.color ?? MyAppColors.buttonfills
                : Colors.transparent),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
              side: widget.variant == Variants.outline
                  ? const BorderSide(color: Colors.black)
                  : const BorderSide(color: Colors.transparent)),
        ),
      ),
      onPressed: widget.onTap ??
          () {
            if (kDebugMode) {
              print('add a function');
            }
          },
      child: SizedBox(
        height: 30,
        child: SizedBox(
          height: widget.height,
          width: widget.width,
          child: (x < 940 && widget.icon != null)
              ? Icon(
                  widget.icon ?? Icons.add,
                  color: Colors.white,
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null)
                      Icon(
                        widget.icon ?? Icons.add,
                        color: widget.variant == Variants.solid
                            ? Colors.white
                            : Colors.black,
                      ),
                    if (widget.icon != null)
                      const SizedBox(
                        width: 15,
                      ),
                    Text(
                      widget.title ?? 'Add Product',
                      style: TextStyle(
                          color: widget.variant == Variants.solid
                              ? Colors.white
                              : Colors.black,
                          fontSize: 18),
                    ),
                    if (widget.icon != null)
                      const SizedBox(
                        width: 15,
                      )
                  ],
                ),
        ),
      ),
    );
  }
}

class CreateButton extends StatelessWidget {
  final Function()? onTap;

  const CreateButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    var x = MediaQuery.of(context).size.width;
    return ElevatedButton(
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        backgroundColor:
            WidgetStateProperty.all<Color>(MyAppColors.buttonfills),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
              side: const BorderSide(color: Colors.transparent)),
        ),
      ),
      onPressed: onTap ??
          () {
            if (kDebugMode) {
              print('Create Button');
            }
          },
      child: SizedBox(
        child: (x < 940)
            ? Icon(
                Icons.add,
                color: Colors.white,
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Create',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
      ),
    );
  }
}

class RefreshButton extends StatelessWidget {
  final Function()? onTap;

  const RefreshButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        backgroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
              side: const BorderSide(color: Colors.black)),
        ),
      ),
      onPressed: onTap ??
          () {
            if (kDebugMode) {
              print('Refresh Button');
            }
          },
      child: SizedBox(
        height: 30,
        child: SizedBox(
            child: Icon(
          Icons.refresh,
          color: Colors.black,
        )),
      ),
    );
  }
}

class StatusViewer extends StatelessWidget {
  final int status;

  StatusViewer({super.key, required this.status});

  static const _statusColor = {
    'Active': Color(0xFF16A34A),
    'On Leave': Color(0xFFD97706),
    'Graduated': Color(0xFF2563EB),
  };

  String label = '';
  Color color = Colors.green;

  @override
  Widget build(BuildContext context) {
    switch(status) {
      case 1:
        label = "Active";
        break;
        case 2:
        label = "Deactivated";
        break;
        case 3:
        label = "Closed";
        break;
      default: label ="Inactive";
    }

    final color = status == 1 ? Colors.green : Colors.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(label,
        style:
            TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: color),
      ),
    );
  }
}

class KPopupMenu extends StatelessWidget {
  final List<KPopupMenuItem> items;

  const KPopupMenu({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      itemBuilder: (BuildContext context) {
        return items
            .map((element) => PopupMenuItem(
                  onTap: element.onTap,
                  child: Row(
                    children: [
                      if (element.icon != null)
                        Icon(
                          element.icon,
                          size: 18,
                        ),
                      if (element.icon != null) kSizedbox10,
                      Text(element.title),
                    ],
                  ),
                ))
            .toList();
      },
    );
  }
}

class KPopupMenuItem {
  final String title;
  final IconData? icon;
  final Function()? onTap;

  const KPopupMenuItem({required this.title, this.icon, this.onTap});
}

class ContainerWithIconCentered extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String? title;
  final Function()? ontap;
  final Function()? onLongPress;
  final Function()? onDoubleTap;
  final Variants variant;

  const ContainerWithIconCentered(
      {super.key,
      required this.icon,
      required this.color,
      this.ontap,
      this.onLongPress,
      this.onDoubleTap,
      this.variant = Variants.solid,
      this.title});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: ontap,
      onLongPress: onLongPress,
      onDoubleTap: onDoubleTap,
      child: Container(
        margin: width < 600
            ? null
            : const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        alignment: Alignment.center,
        // height: 40,
        // width: 40,
        padding: width < 600 ? null : const EdgeInsets.all(10),
        decoration: width < 600
            ? null
            : BoxDecoration(
                color: variant == Variants.solid ? color : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: variant == Variants.outline
                    ? Border.all(color: color)
                    : null),
        child: Icon(
          icon,
          color: width < 600
              ? color
              : variant == Variants.outline
                  ? color
                  : Colors.white60,
          // size: width<600?20: width/70,
          size: width < 600 ? null : 20,
        ),
      ),
    );
  }
}

class ContainerWithTextCentered extends StatelessWidget {
  final String text;
  final Function()? ontap;
  final double? height;
  final double? width;

  final Color? bgColor;

  const ContainerWithTextCentered(
      {super.key,
      required this.text,
      this.bgColor = const Color(0xff126b6e),
      this.ontap,
      this.height = 50,
      this.width});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
          height: height,
          width: width,
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
              color: bgColor, borderRadius: BorderRadius.circular(6)),
          child: Text(
            text,
            style: const TextStyle(color: Colors.white),
          )),
    );
  }
}
// class DateButton extends StatelessWidget {
//   final String title;
//   final Function()? ontap;
//  final DateTime? date ;
//  DateButton({Key? key, this.title = 'From',this.ontap, this.date}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title,style: TextStyle(color: Colors.black,fontSize: 16),),
//         kSizedbox5,
//         InkWell(
//           onTap: ontap,
//           child: Container(padding: EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.black12),
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: Row(
//               children: [
//                 Text(date?.ddMMyyyy??'Select Date',style: TextStyle(color: Colors.black,fontSize: 16),),kSizedbox10,
//                 Icon(Icons.calendar_today),
//               ],
//             ),
//           ),
//         )
//       ],
//     );
//   }
//
//
// }
// class DateButton2 extends StatelessWidget {
//   final String title;
//   final Function()? ontap;
//   final DateTime? date ;
//   DateButton2({Key? key, this.title = 'From',this.ontap, this.date}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//
//       children: [
//         Text(title+":",style: TextStyle(color: Colors.black,fontSize: 16),),
//         kSizedbox5,
//         InkWell(
//           onTap: ontap,
//           child: Container(padding: EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.black12),
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: Row(
//               children: [
//                 Text(date?.datenum??'Select Date',style: TextStyle(color: Colors.black,fontSize: 16),),kSizedbox10,
//                 Icon(Icons.calendar_today),
//               ],
//             ),
//           ),
//         )
//       ],
//     );
//   }
//
//
// }

class ProgressButton extends StatelessWidget {
  final bool isLoading; // Flag to determine if it's loading or not
  final String buttonText; // Text displayed on the button
  final IconData buttonIcon; // Icon displayed on the button
  final VoidCallback onPressed; // Function to execute when button is pressed
  final Color buttonColor; // Color of the button
  final Color progressColor; // Color of the progress indicator
  final double progressSize; // Size of the progress indicator
  final double buttonHeight; // Height of the button

  const ProgressButton({
    super.key,
    required this.isLoading,
    required this.buttonText,
    required this.buttonIcon,
    required this.onPressed,
    this.buttonColor = Colors.blue, // Default button color
    this.progressColor = Colors.white, // Default progress indicator color
    this.progressSize = 16.0, // Default progress indicator size
    this.buttonHeight = 48.0, // Default button height
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: buttonHeight, // Control the height of the button
      child: ElevatedButton.icon(
        onPressed: isLoading ? null : onPressed,
        // Disable button during loading
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor, // ElevatedButton  color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Rounded corners
          ),
        ),
        icon: isLoading
            ? SizedBox(
                width: progressSize, // Dynamic size for the loader
                height: progressSize,
                child: CircularProgressIndicator(
                  strokeWidth: 2.0, // Thickness of the progress indicator
                  color: progressColor, // Color of the loader
                ),
              )
            : Icon(buttonIcon),
        // Display icon when not loading
        label: isLoading
            ? const Text("Loading...") // Loading text while loading
            : Text(buttonText), // ElevatedButton  text when not loading
      ),
    );
  }
}
