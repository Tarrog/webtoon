import 'package:flutter/material.dart';
import 'package:webtoon/screens/detail_screen.dart';

class Webtoon extends StatelessWidget {
  final String title, thumb, id;

  const Webtoon({
    super.key,
    required this.title,
    required this.thumb,
    required this.id,
  });

  Alignment normalizeAlignment(Offset offset, Size size) {
    double nx = (offset.dx / size.width) * 2.0 - 1.0;
    double ny = (offset.dy / size.height) * 2.0 - 1.0;
    nx = nx.clamp(-1.0, 1.0);
    ny = ny.clamp(-1.0, 1.0);
    return Alignment(nx, ny);
  }

  @override
  Widget build(BuildContext context) {
    late Alignment gpos;
    return GestureDetector(
      onTapDown: (details) {
        gpos = normalizeAlignment(details.globalPosition, context.size!);
      },
      onTap: () {
        Navigator.push(
          context,
          scaleRouterBuilder(
            gpos,
            DetailScreen(title: title, thumb: thumb, id: id),
          ),
        );
      },
      child: Column(
        children: [
          Hero(
            tag: '${id}_image',
            child: Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    offset: Offset(10, 10),
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                ],
              ),
              width: 250,
              child: Image.network(
                thumb,
                headers: const {
                  "User-Agent":
                      "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
                },
              ),
            ),
          ),
          SizedBox(height: 10),
          Hero(
            tag: '${id}_title',
            child: Material(
              color: Colors.transparent,
              child: Text(
                title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  PageRouteBuilder<dynamic> slideRouterBuilder(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.fastOutSlowIn;

        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        final offsetAnimation = animation.drive(tween);

        return SlideTransition(position: offsetAnimation, child: child);
      },
      fullscreenDialog: true,
    );
  }

  PageRouteBuilder<dynamic> scaleRouterBuilder(Alignment gpos, Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = 0.0;
        const end = 1.0;
        const curve = Curves.fastOutSlowIn;

        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        final offsetAnimation = animation.drive(tween);

        return ScaleTransition(
          scale: offsetAnimation,
          alignment: gpos,
          child: child,
        );
      },
    );
  }
}
