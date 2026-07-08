class Payment {
  int? id;
  int memberId;
  String month;
  int year;
  int amount;
  int fine;
  String paidDate;
  String status;

  Payment({
    this.id,
    required this.memberId,
    required this.month,
    required this.year,
    required this.amount,
    required this.fine,
    required this.paidDate,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'month': month,
      'year': year,
      'amount': amount,
      'fine': fine,
      'paidDate': paidDate,
      'status': status,
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      id: map['id'],
      memberId: map['memberId'],
      month: map['month'],
      year: map['year'],
      amount: map['amount'],
      fine: map['fine'],
      paidDate: map['paidDate'],
      status: map['status'],
    );
  }
}