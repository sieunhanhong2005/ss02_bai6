CREATE TABLE BOOK (
	Book_id char(5) primary key,
    Book_name varchar(200) not null,
    Book_quantity int check(Book_quantity >= 0),
    Book_price decimal(10,2) default 5000
);
ALTER TABLE BOOK
	ADD Book_date date;
CREATE TABLE BORROW_BOOKS (
	Borrow_id int primary key auto_increment,
    Books_id char(5),
    Borrow_date date default(current_date()),
    foreign key(Books_id) references BOOK(Book_id)
)