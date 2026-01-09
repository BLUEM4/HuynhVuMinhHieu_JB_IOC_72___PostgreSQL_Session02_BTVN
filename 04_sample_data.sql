-- 04_sample_data.sql
-- Chèn dữ liệu mẫu để kiểm thử

-- Categories
insert into categories (category_name, description) values
('Fiction', 'Câu chuyện hư cấu'),
('Non-Fiction', 'Sách dựa trên sự kiện thực tế'),
('Science Fiction', 'Khoa học viễn tưởng');

-- Authors
insert into authors (author_name, bio) values
('J.K. Rowling', 'Tác giả series Harry Potter'),
('George Orwell', 'Tác giả 1984 và Animal Farm'),
('Isaac Asimov', 'Tác giả khoa học viễn tưởng nổi tiếng');

-- Books
insert into books (isbn, title, publication_year, publisher, total_copies, available_copies, category_id) values
('9780747532743', 'Harry Potter and the Philosopher''s Stone', 1997, 'Bloomsbury', 5, 3, 1),
('9780451524935', '1984', 1949, 'Signet Classic', 3, 2, 3),
('9780553293357', 'Foundation', 1951, 'Bantam Spectra', 4, 4, 3);

-- Book_Authors
insert into book_authors (book_id, author_id) values
(1, 1),  -- Harry Potter - J.K. Rowling
(2, 2),  -- 1984 - George Orwell
(3, 3);  -- Foundation - Isaac Asimov

-- Members
insert into members (full_name, email, phone_number, date_of_birth, address, status, join_date) values
('Nguyen Van A', 'a@example.com', '0123456789', '1990-01-01', '123 Street, Hanoi', 'active', '2023-01-01'),
('Tran Thi B', 'b@example.com', '0987654321', '1985-05-15', '456 Road, HCMC', 'active', '2023-02-01'),
('Le Van C', 'c@example.com', '0112233445', '2000-10-10', '789 Avenue, Da Nang', 'inactive', '2023-03-01');

-- Loan_Tickets
insert into loan_tickets (member_id, borrow_date, due_date, actual_return_date) values
(1, '2024-01-01 10:00:00', '2024-01-15 10:00:00', null),
(2, '2024-02-01 10:00:00', '2024-02-15 10:00:00', '2024-02-10 10:00:00'),
(1, '2024-03-01 10:00:00', '2024-03-15 10:00:00', null);

-- Loan_Details
insert into loan_details (ticket_id, book_id) values
(1, 1),  -- Ticket 1: Harry Potter
(1, 2),  -- Ticket 1: 1984
(2, 3),  -- Ticket 2: Foundation
(3, 1);  -- Ticket 3: Harry Potter