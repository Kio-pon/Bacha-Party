from PyQt6 import QtWidgets, uic
from PyQt6.QtCore import Qt
from PyQt6.QtWidgets import QApplication, QMainWindow, QVBoxLayout, QWidget, QPushButton, QComboBox, QLabel, QTableWidgetItem, QTableWidget, QHBoxLayout
from PyQt6.QtWidgets import QTableWidget, QTableWidgetItem

import sys

books = [
["0201144719 9780201144710","An introduction to database systems","Database","Reference Book","True"],
["0805301453 9780805301458","Fundamentals of database systems","Database","Reference Book","False"],
["1571690867 9781571690869","Object oriented programming in Java","OOP","Text Book","False"],
["1842652478 9781842652473","Object oriented programming using C++","OOP","Text Book","False"],
["0070522618 9780070522619","Artificial intelligence","AI","Journal","False"],
["0865760047 9780865760042","The Handbook of artificial intelligence","AI","Journal","False"],
]

category=["Database","OOP","AI"]
class UI(QtWidgets.QMainWindow):
    def __init__(self):
        # Call the inherited classes __init__ method
        super(UI, self).__init__() 
        # Load the .ui file
        uic.loadUi('Lab02.ui', self) 
        self.booksTableWidget.setRowCount(len(books))
        for i in range(len(books)):
            for j in range(5):
                item = QtWidgets.QTableWidgetItem(books[i][j])
                # Make the items non-editable
                item.setFlags(Qt.ItemFlag.ItemIsEnabled | Qt.ItemFlag.ItemIsSelectable) 
                self.booksTableWidget.setItem(i,j,item)
                
                
        # Populate the comboBox 
        ...
        
        # Set current selection of comboBox to None
        self.comboBox.setCurrentIndex(-1) 
        
        # Connect the search function with the search button.
        ...

        # Connect the view function with the view button.
        ...

        # Connect the delete function with the delete button.
        ...

        # Connect the close function with the close button.
        ...
        
    def search(self):     
        """
        Function to search and filter the booksTableWidget 
        based on user input from comboBox, lineEdit, radioButtons, and checkBox.
        """

        # Get user input
        selected_combo = self.comboBox.currentText()
        selected_title = ...
        sel_radio_4 = ...
        sel_radio_5 = ...
        sel_radio_6 = ...
        issued = ...

        # Go through each row in the table
        for row in range(self.booksTableWidget.rowCount()):
            # Get values from the current row
            combo_compare = self.booksTableWidget.item(row, 2)
            title_compare = ...
            radio_compare = ...
            issued_compare = ...

            # Check if the user input and row data matches
            combo_match = selected_combo in {"", combo_compare.text()}  
            title_match = ...   
            issued_match = ...  
            
            radio_match = False
            # Implement radio_match conditions below
            ...

            # Show row if all conditions are satisfied, otherwise hide it
            match = combo_match and title_match and radio_match and issued_match
            self.booksTableWidget.setRowHidden(row, not match)

        pass
    
    def view(self):
        # Get the currently selected row
        curr_row = self.booksTableWidget.currentRow()

        if curr_row >= 0:
            # Extract values from the selected row
            isbn = self.booksTableWidget.item(curr_row,0).text()   
            title = ...  
            cat = ...   
            rad = ...    
            issue = ...  

            # Create and show the detailed view window
            self.view = ...
            self.view.show()

            # Reset current selection
            self.booksTableWidget.setCurrentItem(None)
        else:
            # Show a warning if no row is selected
            ...
            
        pass
        
    def delete(self):
        # Get the currently selected row
        row_delete = ...

        if row_delete >= 0:
            # Ask for confirmation before deleting
            confirmation = QtWidgets.QMessageBox.warning(
                ...
            )

            # If user confirms, delete the row and set current item to None
            if confirmation == QtWidgets.QMessageBox.StandardButton.Yes:
                ...
                self.booksTableWidget.setCurrentItem(None)
        else:
            # Show warning if no row is selected
            ...
        pass
    
    def close(self):
        # Close the form
        ...
        pass
            
 
class ViewBook(QtWidgets.QMainWindow):
    def __init__(self, isbn, title, cat, rad, issue):
        super(ViewBook, self).__init__()
        # Load the UI file
        uic.loadUi('view.ui', self)

        # Disable inputs (make them read-only)
        ...

        # Set values in fields
        ...

        # Select the correct radio button
        if rad == ...:
            ...
        elif rad == ...:
            ...
        elif rad == ...:
            ...

        # Set checkbox if issued
        if issue == ...:
            ...

        
if __name__ == "__main__":
    app = QtWidgets.QApplication(sys.argv)
    window = UI()
    window.show()
    sys.exit(app.exec())
