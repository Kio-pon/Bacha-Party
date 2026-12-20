# Import necessary libraries
import sys
import datetime
from PyQt6 import QtWidgets, uic, QtGui, QtCore
from PyQt6.QtWidgets import (
    QMainWindow,
    QApplication,
    QLabel,
    QComboBox,
    QCheckBox,
    QListWidget,
    QLineEdit,
    QMessageBox,
    QDateEdit,
    QRadioButton,
)


class UI(QtWidgets.QMainWindow):
    def __init__(self):
        super(UI, self).__init__()

        # Load the .ui file here
        # Example:
        uic.loadUi("library management system.ui", self)
        # uic.loadUi('frontend.ui', self)

        # --- Setup UI defaults here ---
        # Example:
        self.issuedbyinput.setEnabled(False)
        self.issuedondate.setEnabled(False)

        # --- Connect widgets to functions ---
        # Example: checkbox, buttons, dropdown changes
        # self.Issued.stateChanged.connect(self.handle_click)

        self.issuedcheckbox.stateChanged.connect(self.handle_click)
        self.categorybox.addItems(
            ["OOP", "Database Systems", "Artificial Intelligence"]
        )
        self.subcategorybox.addItems(["C++", "Java"])
        self.categorybox.currentIndexChanged.connect(self.category_changed)
        self.addbutton.clicked.connect(self.add_author)
        self.closebutton.clicked.connect(self.close)
        self.okay.clicked.connect(self.validate_form)

        # --- Show the GUI ---
        self.show()

    # Function to handle checkbox toggle for Issued/Not Issued
    def handle_click(self):
        """
        Enable or disable the 'Issued By' and 'Issued On' fields
        depending on whether the checkbox is checked.
        """
        # Hint: use self.IssuedBy.setEnabled(True/False)
        if self.issuedcheckbox.isChecked():
            self.issuedbyinput.setEnabled(True)
            self.issuedondate.setEnabled(True)
        else:
            self.issuedbyinput.setEnabled(False)
            self.issuedondate.setEnabled(False)

    # Function to update subcategories based on selected category
    def category_changed(self, index):
        """
        Load the correct subcategories into the SubcategoryBox
        when a category is selected.
        """
        # Hint: clear existing items and add new ones based on category
        if index == 0:
            self.subcategorybox.clear()
            self.subcategorybox.addItems(["ERD", "SQL", "OLAP", "Data Mining"])
        elif index == 1:
            self.subcategorybox.clear()
            self.subcategorybox.addItems(["C++", "Java"])
        elif index == 2:
            self.subcategorybox.clear()
            self.subcategorybox.addItems(
                ["Machine Leaning", "Robotics", "Computer Vision"]
            )

    # Function to add authors to the list
    def add_author(self):
        """
        Add the author name from the input field to the authors list box.
        """
        # Hint: use self.authorsList.addItem(authorName)
        self.authorlistwidget.addItem(self.authornameinput.text())
        self.authornameinput.clear()

    # Function to validate form entries before submission

    def validate_form(self):
        """
        Perform form validation based on these rules:
        1. ISBN should not be more than 12 characters long.
        2. Purchased date should not be in the future.
        3. Journals should have no authors; other books need at least one author.
        4. If the book is issued, ensure 'Issued To' is filled and date is valid.
        """
        # Hint: Access values using self.ISBNBox.text(), self.purchasedOnBox.date(), etc.
        # Use conditions to check validity and set 'warning' messages.
        # Display message box for feedback.
        # self.Journal.toggled.connect(self.validate_form)
        # self.referencebook.toggled.connect(self.validate_form)
        # self.textbook.toggled.connect(self.validate_form)

        Correction = [0, 0, 0, 0]  # list of 1 options correct
        nameis = self.nameinput.text()
        if nameis == "":
            msg = QMessageBox()
            msg.setText("Name should not be empty")
            msg.exec()
        isbn = self.isbninput.text().strip()
        if not isbn:
            msg = QMessageBox()
            msg.setText("ISBN should not be empty")
            msg.exec()
        elif isinstance(isbn, int):
            msg4 = QMessageBox()
            msg4.setText("you can only enter numbers in this field.")
            msg4.exec()
        elif len(isbn) > 12:
            msg2 = QMessageBox()
            msg2.setText(
                "The Length of ISBN is greater than 12 or Purchased On Date is greater than today"
            )
            msg2.exec()
        else:
            Correction[0] = 1  # when isbn passes check first condition set to 1

            # widget list check

        purchased = self.purchasedon_2.date()  # date when buy
        if purchased >= QtCore.QDate.currentDate():
            msg3 = QMessageBox()
            msg3.setText(
                "The Length of ISBN is greater than 12 or Purchased On Date is greater than today"
            )
            msg3.exec()
        else:
            Correction[1] = 1  # set next idx to 1

        counts = self.authorlistwidget.count()
        if self.Journal.isChecked() and counts > 0:
            msg3 = QMessageBox()
            msg3.setText("Book of Journal Type should have no authors.")
            msg3.exec()
        elif (
            self.textbook.isChecked() or self.referencebook.isChecked()
        ) and counts == 0:
            msg3 = QMessageBox()
            msg3.setText(
                "Reference Books or Text Books should have atleast one author."
            )
            msg3.exec()
        else:
            Correction[2] = 1  # update next index to 1

        if (
            not self.Journal.isChecked()
            and not self.textbook.isChecked()
            and not self.referencebook.isChecked()
        ):
            msg3 = QMessageBox()
            msg3.setText(
                "At least one field should be selected (Journal/ Textbook/ ReferenceBook)."
            )
            msg3.exec()

        # if issed check box, issued on must not be empty
        issuedto = self.issuedbyinput.text()
        issuedon = self.issuedondate.date()

        if self.issuedcheckbox.isChecked() and (
            self.issuedbyinput.text() == ""
            or (purchased > issuedon or QtCore.QDate.currentDate() < issuedon)
        ):
            msg3 = QMessageBox()
            msg3.setText(
                "Issued to in empty or Issued date is not between Purchased date and Today's date."
            )
            msg3.exec()
        else:
            Correction[3] = 1

        if Correction == [1, 1, 1, 1]:
            msg3 = QMessageBox()
            msg3.setText("Book Added successfully!")
            msg3.exec()


# Boilerplate code to run the app
app = QtWidgets.QApplication(sys.argv)
window = UI()
app.exec()
