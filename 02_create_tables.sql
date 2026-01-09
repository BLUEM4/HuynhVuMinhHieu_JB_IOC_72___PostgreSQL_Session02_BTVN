-- 02_create_tables.sql

-- 1. Bảng Thể loại (Categories)
create table categories (
    category_id serial primary key,
    category_name varchar(100) not null,
    description text
);

-- 2. Bảng Tác giả (Authors)
create table authors (
    author_id serial primary key,
    author_name varchar(100) not null,
    bio text
);

-- 3. Bảng Sách (Books)
create table books (
    book_id serial primary key,
    isbn varchar(20) not null unique, 
    title varchar(255) not null,
    publication_year integer,
    publisher varchar(100),
    total_copies integer default 0,
    available_copies integer default 0,
    category_id integer 
);

-- 4. Bảng Trung gian Sách - Tác giả (Book_Authors) - Quan hệ N-N
create table book_authors (
    book_id integer,
    author_id integer,
    primary key (book_id, author_id) 
);

-- 5. Bảng Thành viên (Members)
create table members (
    member_id serial primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique, 
    phone_number varchar(15),
    date_of_birth date,
    address text,
    status varchar(10) default 'active', 
    join_date date default current_date
);

-- 6. Bảng Phiếu mượn (Loan_Tickets/Borrow_Records)
create table loan_tickets (
    ticket_id bigserial primary key, 
    member_id integer,
    borrow_date timestamp default current_timestamp,
    due_date timestamp not null,
    actual_return_date timestamp 
);

-- 7. Bảng Chi tiết mượn (Loan_Details) - Quan hệ N-N giữa Phiếu và Sách
create table loan_details (
    ticket_id bigint,
    book_id integer,
    primary key (ticket_id, book_id)
);