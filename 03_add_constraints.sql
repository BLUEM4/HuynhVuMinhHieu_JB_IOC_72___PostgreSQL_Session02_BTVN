-- 03_add_constraints.sql
-- Thêm ràng buộc cho các bảng


-- Categories
alter table categories
add constraint uq_categories_name unique (category_name);

-- Authors
alter table authors
add constraint uq_authors_name unique (author_name);

-- Books
alter table books
add constraint ck_books_publication_year check (publication_year > 0),
add constraint ck_books_total_copies check (total_copies >= 0),
add constraint ck_books_available_copies check (available_copies >= 0 and available_copies <= total_copies),
add constraint fk_books_category foreign key (category_id) references categories(category_id);

-- Book_Authors
alter table book_authors
add constraint fk_book_authors_book foreign key (book_id) references books(book_id) on delete cascade,
add constraint fk_book_authors_author foreign key (author_id) references authors(author_id) on delete cascade;

-- Members
alter table members
add constraint ck_members_status check (status in ('active', 'inactive')),
add constraint ck_members_join_date check (join_date <= current_date),
add constraint ck_members_birth_date check (date_of_birth < current_date);

-- Loan_Tickets
alter table loan_tickets
add constraint ck_loan_tickets_dates check (borrow_date <= due_date and (actual_return_date is null or actual_return_date >= borrow_date)),
add constraint fk_loan_tickets_member foreign key (member_id) references members(member_id);

-- Loan_Details
alter table loan_details
add constraint fk_loan_details_ticket foreign key (ticket_id) references loan_tickets(ticket_id) on delete cascade,
add constraint fk_loan_details_book foreign key (book_id) references books(book_id) on delete cascade;