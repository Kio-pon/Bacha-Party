from PyQt6 import QtWidgets, uic
from PyQt6.QtWidgets import QApplication
import sys

# Sample book data
books = [
    ["0201144719 9780201144710", "An introduction to database systems", "Database", "Reference Book", "True"],
    ["0805301453 9780805301458", "Fundamentals of database systems", "Database", "Reference Book", "False"],
    ["1571690867 9781571690869", "Object oriented programming in Java", "OOP", "Text Book", "False"],
    ["1842652478 9781842652473", "Object oriented programming using C++", "OOP", "Text Book", "False"],
    ["0070522618 9780070522619", "Artificial intelligence", "AI", "Journal", "False"],
    ["0865760047 9780865760042", "The Handbook of artificial intelligence", "AI", "Journal", "False"],
]

# Categories for dropdown
category = ["Database", "OOP", "AI"]


class UI(QtWidgets.QMainWindow):
    def __init__(self):
        """
        Initialize the main window:
        - Load the UI file.
        - Populate the table with book data.
        - Fill the category dropdown (comboBox).
        - Connect buttons to their respective functions.
        """
        super(UI, self).__init__()

    def search(self):
        """
        Search and filter the table based on:
        - Selected category (comboBox)
        - Title text (lineEdit)
        - Book type (radio buttons)
        - Issued status (checkBox)
        """

    def view(self):
        """
        Show details of the currently selected book:
        - Get selected row values (ISBN, title, category, type, issued status).
        - Open a new window to display book details.
        - Clear current selection after viewing.
        - Show a warning if no row is selected.
        """

    def delete(self):
        """
        Delete the currently selected row:
        - Confirm deletion with the user.
        - If confirmed, remove the row from the table.
        - Show a warning if no row is selected.
        """

    def close(self):
        """
        Close the application window.
        """


class ViewBook(QtWidgets.QMainWindow):
    def __init__(self, isbn, title, cat, rad, issue):
        """
        Initialize the detailed view window:
        - Load the 'view.ui' file.
        - Disable input fields (read-only mode).
        - Display book details (ISBN, title, category, type, issued status).
        """
        super(ViewBook, self).__init__()


if __name__ == "__main__":
    app = QtWidgets.QApplication(sys.argv)
    window = UI()
    window.show()
    sys.exit(app.exec())
