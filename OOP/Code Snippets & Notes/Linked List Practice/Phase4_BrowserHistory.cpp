#include <iostream>
#include <string>
using namespace std;

struct DNode {
    string data;
    DNode *prev, *next;
    DNode(string v) : data(v), prev(nullptr), next(nullptr) {}
};

class BrowserHistory {
private:
    DNode* current;
    
public:
    BrowserHistory(string homepage) {
        current = new DNode(homepage);
    }

    void visit(string url) {
        DNode* newNode = new DNode(url);
        
        // Clear forward history
        if (current->next) {
            DNode* temp = current->next;
            // Ideally delete all forward nodes to prevent leaks
            while (temp) {
                DNode* toDel = temp;
                temp = temp->next;
                delete toDel;
            }
        }
        
        current->next = newNode;
        newNode->prev = current;
        current = newNode; // Move to new page
        cout << "Visited: " << url << endl;
    }

    string back(int steps) {
        while (steps > 0 && current->prev) {
            current = current->prev;
            steps--;
        }
        return current->data;
    }

    string forward(int steps) {
        while (steps > 0 && current->next) {
            current = current->next;
            steps--;
        }
        return current->data;
    }
    
    // Helper to visualize (Bonus)
    void printHistory() {
        DNode* temp = current;
        while (temp->prev) temp = temp->prev; // Go to start
        cout << "Full History: ";
        while (temp) {
            if (temp == current) cout << "[" << temp->data << "] ";
            else cout << temp->data << " ";
            temp = temp->next;
        }
        cout << endl;
    }
};

int main() {
    cout << "--- Phase 4: Browser History ---" << endl;
    BrowserHistory browser("google.com");
    browser.visit("facebook.com");
    browser.visit("youtube.com");
    browser.printHistory();
    
    cout << "Back 1: " << browser.back(1) << endl;
    cout << "Back 1: " << browser.back(1) << endl;
    browser.printHistory();
    
    cout << "Forward 1: " << browser.forward(1) << endl;
    browser.printHistory();
    
    browser.visit("linkedin.com"); // Should clear youtube.com forward history
    browser.printHistory();
    
    return 0;
}
