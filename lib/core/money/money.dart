class Money implements Comparable <Money>{
  const Money(this.paise);

  static const zero = Money(0);

  final int paise;

  factory Money.parse(String input){
    final s = input.trim();
    final match = RegExp(r'^(-?)(\d+)(?:\.(\d{1,2}))?$').firstMatch(s);
    if(match == null) throw Exception('Invalid Money: "$input"');
    final negative = match.group(1) == '-';
    final rupees = int.parse(match.group(2)!);
    final fraction = (match.group(3) ?? '').padRight(2 , '0');
    final total = rupees*100 + int.parse(fraction);
    return Money(negative ? -total : total);

  }
  //always paise in int not double
  int toJson() => paise;
  factory Money.fromJson(int json) => Money(json);

  bool get isNegative => paise < 0;
  bool get isZero =>  paise == 0;

  Money operator +(Money o) => Money(paise + o.paise);
  Money operator -(Money o) => Money(paise - o.paise);
  Money operator -() => Money(-paise);

  //price * quantity
  Money operator *(int qty) => Money(paise * qty);

  bool operator > (Money o) => paise > o.paise;
  bool operator >= (Money o) => paise >= o.paise;
  bool operator < (Money o) => paise < o.paise;
  bool operator <= (Money o) => paise <= o.paise;


  // devide by positive int. rounding half away from zero

  Money devideBy(int n) {
    assert (n > 0);
    final sign = paise < 0 ? -1 : 1;
    return Money(sign * ((paise.abs() * 2 + n) ~/ (2 * n)));
  }

  //percentage of base display only 
  double parcentOf (Money base) => 
  base.paise == 0 ? 0 : paise * 100 / base.paise;

  //Indian grouping :  1,00,000

  String format ({bool withSymbol = true}) {
    final abso = paise.abs();
    final rupess = _group((abso ~/100).toString());
    final p = (abso % 100).toString().padLeft(2, '0');
    return '${paise < 0 ? '-' : ''}${withSymbol ? '₹' : ''} $rupess.$p';
  }
  
  static String _group(String digits) {
    if (digits.length <= 3 ) return digits;
    final head = digits.substring(0, digits.length - 3);
    final tail = digits.substring(digits.length - 3);
    final group = head.replaceAllMapped(RegExp(r'\B(?=(\d{2})+(?!\d))'),
    (_) => ',',
    );
    return '$group,$tail';
  }

  @override
  int compareTo(Money other) => paise.compareTo(other.paise);

  @override
  bool operator == (Object other) => other is Money && other.paise == paise;

  @override
  int get hashCode => paise.hashCode;

  @override
  String toString() =>  'Money($paise paise)';

}