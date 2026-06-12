void main() {
  // 9. ATM Example: Create a simple ATM program with:
  // • Option to deposit or withdraw money.
  // • Input validation: if the value is empty,
  //   show a message "You must enter a value".
  // • Allow up to 3 attempts if the user enters invalid input.

  SavingsAccount khaledAccount = SavingsAccount(
    accName: "Khaled gamal",
    balance: 1000.0,
    Rate: 5.0,
  );
  SavingsAccount saraAccount = SavingsAccount(
    accName: "Sara Mohamed",
    balance: 1500.0,
    Rate: 4.0,
  );
  CurrentAccount ahmedAccount = CurrentAccount(
    accName: "Ahmed Ali",
    balance: 500.0,
    MaxDeptLimit: 500.0,
  );

  print('----------- Savings account 1 -----------');
  khaledAccount.displayAccountInfo();
  khaledAccount.withdraw(200.0);
  khaledAccount.applyincrement();
  khaledAccount.money();

  print('\n----------- Savings account 2 -----------');
  saraAccount.displayAccountInfo();
  saraAccount.withdraw(200.0);
  saraAccount.applyincrement();
  saraAccount.deposit(300.0);
  saraAccount.money();

  print('\n----------- Current account -----------');
  ahmedAccount.displayAccountInfo();
  ahmedAccount.deposit(400.0);
  ahmedAccount.withdraw(1500.0); // Failed
  ahmedAccount.money();
}

abstract class Account {
  final String accountName;
  double _balance;

  Account(this.accountName, this._balance) {}

  get balance => _balance;
  void deposit(double amount) {}
  void withdraw(double amount) {}

  void displayAccountInfo() {
    print('-- Account info:');
    print("Account Name: $accountName");
    print("Balance: $_balance");
  }

  void money() {
    print("Balance: $_balance");
  }
}

class SavingsAccount extends Account {
  double Rate;

  SavingsAccount({String? accName, double? balance, this.Rate = 0})
    : super(accName!, balance!);

  void applyincrement() {
    double increment = _balance * (Rate / 100);
    deposit(increment);
  }

  @override
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("Deposited: $amount");
    } else {
      print("You must enter a value.");
    }
  }

  @override
  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
      print("Withdrew: $amount");
    } else {
      print("balance is not enough in Account.");
    }
  }
}

class CurrentAccount extends Account {
  double MaxDeptLimit;

  CurrentAccount({String? accName, double? balance, this.MaxDeptLimit = 0})
    : super(accName!, balance!);

  @override
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("Deposited: $amount");
    } else {
      print("Deposit amount must be positive.");
    }
  }

  @override
  void withdraw(double amount) {
    if (amount <= _balance + MaxDeptLimit) {
      _balance -= amount;
    } else {
      print("Exceeded overdraft limit in Current Account.");
    }
  }
}
