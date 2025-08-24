class BankAccount {
  String accountNumber;
  String ownerName;
  double balance;

  BankAccount({
    required this.accountNumber,
    required this.ownerName,
    this.balance = 0.0,
  });

  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
      print('Gửi tiền thành công: $amount');
    } else {
      print('Số tiền gửi phải lớn hơn 0.');
    }
  }

  void withdraw(double amount) {
    if (amount > balance) {
      print('Số dư không đủ để rút.');
    } else if (amount <= 0) {
      print('Số tiền rút phải lớn hơn 0.');
    } else {
      balance -= amount;
      print('Rút tiền thành công: $amount');
    }
  }

  void showBalance() {
    print('Số dư tài khoản: $balance');
  }
}

void main() {
  var account = BankAccount(
    accountNumber: '123456789',
    ownerName: 'Nguyen Van A',
    balance: 1000.0,
  );

  account.showBalance();
  account.deposit(500);
  account.showBalance();
  account.withdraw(2000);
  account.withdraw(300);
  account.showBalance();
}