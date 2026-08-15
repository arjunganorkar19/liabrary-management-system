#Liabrary Management System
library = {
    1:{ "title" : "Wings of Fire" ,
          "author" : "A. P. J. Abdul Kalam" ,
          "status" : "Available"  
    } ,
    2:{ "title" : "Malgudi Days" ,
          "author" : "R. K. Narayan" ,
          "status" : "Available"  
    }
}


def add_book():
    book_id = int(input("Enter Book ID :"))
    title = input("Enter Book Title :")
    author = input("Enter Author Name :")

    library[book_id] = { 
        "title" : title ,
          "author" : author ,
          "status" : "Available"
    }
    print("Book added successfully !")

def view_books():
    if not library :
        print("Liabrary is empty")
        return

    print("\n=== ALL BOOKS ===")

    for book_id , book in library.items():
        print("Book_ID :", book_id)
        print("Title :", book["title"])
        print("Author :", book["author"])
        print("Status :", book["status"])
        print("-------------------")

def search_book():
    book_id =int(input("Enter Book ID to search:"))

    if book_id in library :
        book = library[book_id]

        print("\nBook Found!")
        print("Title :",  book["title"])
        print("Author :", book["author"])
        print("Status :", book["status"])
    else:
        print("Book not found")
                        
def issue_book():
    book_id =int(input("Enter Book ID to issue :"))

    if book_id in library :
        if library[book_id]["status"] == "Available" :
           library[book_id]["status"] == "Issued"
           print("Book issued successfully")
        else:
            print("Book already issued")
    else:
        print("Book not found")

def return_book():
    book_id =int(input("Enter Book ID to return :"))

    if book_id in library :
        if library[book_id]["status"] == "Issued":
           library[book_id]["status"] == "Available" 
           print("Book returned successfully")
        else:
            print("Book already available")
    else:
        print("Book not found")

def delete_book():
    book_id =int(input("Enter Book ID to delete :"))  

    if book_id in library :
        del library[book_id]
        print("Book deleted successfully")
    else:
        print("Book not found")

while True:
    print("\n=== LIBRARY MANAGEMENT SYSTEM ===") 
    print("1. Add Book")
    print("2. View Book") 
    print("3. Search Book")
    print("4. Issue Book")
    print("5. Return Book")
    print("6. Delete Book")
    print("7. Exit") 

    choice = input("Enter you choice :") 

    if choice == "1":
        add_book()

    elif choice == "2":
        view_books() 

    elif choice == "3":
        search_book()

    elif choice == "4":
        issue_book() 

    elif choice == "5":
        return_book()

    elif choice == "6":
        delete_book() 

    elif choice == "7":
        print("Thank you for using Liabrary Management System .")
        break

    else:
        print("Invalid choice, please try again")

        

   