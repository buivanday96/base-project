import 'package:intl/intl.dart';

/// Common formatting/parsing helpers.
///
/// Notes:
/// - Formatting uses `intl` for locale-aware output.
/// - Parsing methods are intentionally conservative (best-effort) and return
///   `null` on failure instead of throwing.
extension DateTimeFormattingX on DateTime {
  /// Format: `yyyy-MM-dd` (e.g. `2026-03-30`)
  String formatYmd({String? locale}) =>
      DateFormat('yyyy-MM-dd', locale).format(this);

  /// Format: `dd/MM/yyyy` (e.g. `30/03/2026`)
  String formatDmy({String? locale}) =>
      DateFormat('dd/MM/yyyy', locale).format(this);

  /// Format: `HH:mm:ss` (24h time, e.g. `14:05:09`)
  String formatTimeHms({String? locale}) =>
      DateFormat('HH:mm:ss', locale).format(this);

  /// ISO8601 in UTC (e.g. `2026-03-30T07:05:09.000Z`)
  String toIso8601UtcString() => toUtc().toIso8601String();
}

extension StringParsingX on String {
  /// Best-effort ISO8601 parse. Returns `null` if the string is invalid.
  DateTime? tryParseIso8601() => DateTime.tryParse(trim());

  /// Best-effort integer parse.
  ///
  /// Accepts common grouping separators like `,` or whitespace.
  int? tryParseInt() {
    final input = trim();
    if (input.isEmpty) return null;

    // Keep only digits and an optional leading minus sign.
    // Also treat '.'/',' as grouping separators (remove them).
    final cleaned = input
        .replaceAll(RegExp(r'[^0-9\-\.,]'), '')
        .replaceAll('.', '')
        .replaceAll(',', '');

    return int.tryParse(cleaned);
  }

  /// Best-effort double parse.
  ///
  /// Handles:
  /// - grouping separators `,`/` ` and decimal separators `.` or `,`
  /// - common currency symbols by stripping non-numeric characters
  double? tryParseDouble() {
    final input = trim();
    if (input.isEmpty) return null;

    // Remove everything except digits, `-`, `.` and `,`.
    final candidate = input.replaceAll(RegExp(r'[^0-9\-\.,]'), '');

    if (candidate.isEmpty) return null;

    final lastDot = candidate.lastIndexOf('.');
    final lastComma = candidate.lastIndexOf(',');
    final hasDot = lastDot >= 0;
    final hasComma = lastComma >= 0;

    // Decide decimal separator by the rightmost occurrence.
    final decimalSeparator = switch ((hasDot, hasComma)) {
      (true, true) => lastDot > lastComma ? '.' : ',',
      (true, false) => '.',
      (false, true) => ',',
      _ => null,
    };

    // Normalize to a string that `double.tryParse` can understand:
    // - use '.' as decimal separator
    // - remove grouping separators
    final normalized = switch (decimalSeparator) {
      '.' => () {
          final integerPart = candidate.substring(0, lastDot);
          final fractionalPart = candidate.substring(lastDot + 1);

          final integerDigits =
              integerPart.replaceAll(RegExp(r'[.,]'), '');
          final fractionalDigits = fractionalPart.replaceAll(',', '');

          if (fractionalDigits.isEmpty) return integerDigits;
          return '$integerDigits.$fractionalDigits';
        }(),
      ',' => () {
          final integerPart = candidate.substring(0, lastComma);
          final fractionalPart = candidate.substring(lastComma + 1);

          final integerDigits =
              integerPart.replaceAll(RegExp(r'[.,]'), '');
          final fractionalDigits = fractionalPart.replaceAll('.', '');

          if (fractionalDigits.isEmpty) return integerDigits;
          return '$integerDigits.$fractionalDigits';
        }(),
      null => candidate.replaceAll('.', '').replaceAll(',', ''),
      _ => candidate,
    };

    return double.tryParse(normalized);
  }
}

extension NumFormattingX on num {
  /// Format with a fixed number of decimals and WITHOUT grouping separators.
  ///
  /// Example (en_US):
  /// - `1234.5.formatFixed(decimalDigits: 2)` -> `1234.50`
  String formatFixed({
    int decimalDigits = 0,
    String? locale,
  }) {
    assert(decimalDigits >= 0);

    final f = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: decimalDigits,
    );
    f.turnOffGrouping();

    return f.format(this);
  }

  /// Format with grouping separators (thousands separators), with decimals.
  ///
  /// Example (en_US):
  /// - `1234.5.formatWithGrouping(decimalDigits: 2)` -> `1,234.50`
  String formatWithGrouping({
    int decimalDigits = 0,
    String? locale,
  }) {
    assert(decimalDigits >= 0);

    final f = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: decimalDigits,
    );
    return f.format(this);
  }

  /// Compact format (e.g. `1200` -> `1.2K`, `1200000` -> `1.2M`).
  String formatCompact({
    String? locale,
    bool explicitSign = false,
  }) {
    final f = NumberFormat.compact(
      locale: locale,
      explicitSign: explicitSign,
    );
    return f.format(this);
  }
}

