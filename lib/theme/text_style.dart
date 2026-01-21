import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StyledText extends StatelessWidget {
  const StyledText(this.text, {super.key});

  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.kanit(
        textStyle: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

class StyledTitle extends StatelessWidget {
  const StyledTitle(this.title, {super.key});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: GoogleFonts.poppins(
        textStyle: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}

class StyledHeadline extends StatelessWidget {
  const StyledHeadline(this.headline, {super.key});
  final String headline;
  @override
  Widget build(BuildContext context) {
    return Text(
      headline.toUpperCase(),
      style: GoogleFonts.montserrat(
        textStyle: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
