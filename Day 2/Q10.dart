void main() {
  // 10. Create a class 'book' that holds data like
  //   id, name of book, category, num of pages, author and bool isFree.
  //   And also create class 'library', this class includes many of methods
  //   (display book data, search for book, add one book, add list of books, delete book).
  //   Then use all library methods in main.

  Library library = Library();
  library.addOneBook(
    Book(
      id: 1,
      name: 'The Great Gatsby',
      category: 'Fiction',
      numOfPages: 180,
      author: 'F. Scott Fitzgerald',
      isFree: true,
    ),
  );
  library.addListOfBooks([
    Book(
      id: 2,
      name: 'To Kill a Mockingbird',
      category: 'Fiction',
      numOfPages: 281,
      author: 'Harper Lee',
      isFree: false,
    ),
    Book(
      id: 3,
      name: '1984',
      category: 'Dystopian',
      numOfPages: 328,
      author: 'George Orwell',
      isFree: true,
    ),
  ]);

  library.displayBookData();
  library.searchForBook('1984');
  library.deleteBook(2);
}

class Book {
  int? id;
  String? name;
  String? category;
  int? numOfPages;
  String? author;
  bool? isFree;

  Book({
    this.id,
    this.name,
    this.category,
    this.numOfPages,
    this.author,
    this.isFree,
  });
}

class Library {
  List<Book> books = [];

  void displayBookData() {
    for (var book in books) {
      print('''\nID: ${book.id}, 
        Name: ${book.name}, 
        Category: ${book.category}, 
        Pages: ${book.numOfPages}, 
        Author: ${book.author}, 
        Is Free: ${book.isFree}''');
    }
  }

  void searchForBook(String name) {
    for (var book in books) {
      if (book.name?.toLowerCase() == name.toLowerCase()) {
        print('''\nBook found: ID: ${book.id}, 
          Name: ${book.name}, 
          Category: ${book.category}, 
          Pages: ${book.numOfPages}, 
          Author: ${book.author}, 
          Is Free: ${book.isFree}''');
        return;
      }
    }
    print('\nBook not found');
  }

  void addOneBook(Book book) {
    books.add(book);
    print('\nOne Book added: ID: ${book.id}, Name: ${book.name}');
  }

  void addListOfBooks(List<Book> newBooks) {
    books.addAll(newBooks);
    print('\n${newBooks.length} books added to the library');
  }

  void deleteBook(int id) {
    books.removeWhere((book) => book.id == id);
    print('\nBook with ID $id deleted from the library');
  }
}
