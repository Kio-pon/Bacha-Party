#include <iostream>
#include <string>
using namespace std;

class Payment
{
private:
	double amount;

public:
	Payment(double amt = 0.0) : amount(amt) {}

	double getAmount() { return amount; }
	void setAmount(double amt) { amount = amt; }

	virtual void paymentDetails()
	{
		cout << "The payment amount is $" << amount << "." << endl;
	}
};

class CashPayment : public Payment
{
public:
	CashPayment(double a) : Payment(a) {}

	void paymentDetails() override
	{
		cout << "Amount of cash payment: " << getAmount() << endl;
	}
};

class CreditCardPayment : public Payment
{
private:
	string name, expirationDate, creditCardNumber;

public:
	CreditCardPayment(double a, string n, string exp, string ccNum)
		: Payment(a), name(n), expirationDate(exp), creditCardNumber(ccNum)
	{
	}

	void paymentDetails() override
	{
		cout << "Amount of credit card payment: " << getAmount() << endl;
		cout << "Name on the credit card: " << name << endl;
		cout << "Expiration date: " << expirationDate << endl;
		cout << "Credit card number: " << creditCardNumber << endl;
	}
};

int main()
{
	CashPayment cp1(75.25);
	CashPayment cp2(36.95);
	CreditCardPayment ccp1(95.15, "Smith", "12/21/2009", "321654987");
	CreditCardPayment ccp2(45.75, "James", "10/30/2008", "963852741");

	cout << "Details of Cash #1..." << endl;
	cp1.paymentDetails();

	cout << "\nDetails of Cash #2..." << endl;
	cp2.paymentDetails();

	cout << "\nDetails of Credit Card #1..." << endl;
	ccp1.paymentDetails();

	cout << "\nDetails of Credit Card #2..." << endl;
	ccp2.paymentDetails();

	return 0;
}