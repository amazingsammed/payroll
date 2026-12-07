import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileWidget;
  final Widget? tabletWidget;
  final Widget desktopWidget;

  const ResponsiveLayout({
    super.key,
    required this.mobileWidget,
    this.tabletWidget,
    required this.desktopWidget,
  });

  @override
  Widget build(BuildContext context) {
    return getResponsiveWidget(context);
  }

  Widget getResponsiveWidget(BuildContext context) {
    //  return desktopWidget;
    var screenWidth = MediaQuery.of(context).size.width;
    //var screenHeight = MediaQuery.of(context).size.height;

    if (screenWidth >= 600) {
      return desktopWidget;
    } else if (tabletWidget != null) {
      return tabletWidget ?? mobileWidget;
    } else {
      return mobileWidget;
    }
  }
}

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1100 &&
      MediaQuery.of(context).size.width >= 600;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;
}

// class MainPageContainer extends StatelessWidget {
//   final Widget child;
//
//   const MainPageContainer({super.key, required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: SizedBox(
//       width: 1400,
//       child: Card(
//         margin: EdgeInsets.all(20),
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: child,
//         ),
//       ),
//     ));
//   }
// }

AppBar? mainPageAppBar({required String title}){
  return AppBar(
    automaticallyImplyLeading: false,
    title: Text(title),
  );
}

/// Consistent page wrapper — max-width constrained, padded content area.
class MainPageContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  const MainPageContainer({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(24),
      child: child,
    );
  }
}
