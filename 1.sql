EXPLAIN ANALYZE SELECT * FROM book WHERE author ILIKE '%Rowling%';
EXPLAIN ANALYZE SELECT * FROM book WHERE genre = 'Fantasy';

CREATE INDEX idx_genre ON book(genre);

CREATE INDEX idx_author ON book(author);

EXPLAIN ANALYZE SELECT * FROM book WHERE author ILIKE '%Rowling%';
EXPLAIN ANALYZE SELECT * FROM book WHERE genre = 'Fantasy';

--Thử nghiệm các loại chỉ mục khác nhau
--B-tree: Dùng cho truy vấn genre = 'Fantasy' → hiệu quả cao.
--GIN: Dùng cho truy vấn ILIKE '%Rowling%' → phù hợp hơn với tìm kiếm mẫu.

CREATE INDEX idx_genre_clustered ON book(genre);

CLUSTER book USING idx_genre_clustered;

--5. Loại chỉ mục nào hiệu quả nhất cho từng loại truy vấn?
--genre = 'Fantasy': B-tree hiệu quả nhất.
--author ILIKE '%Rowling%': GIN hiệu quả nhất.
--Khi nào Hash index không được khuyến khích trong PostgreSQL?
--Khi cần dùng các toán tử khác = như <, >, LIKE.
--Vì Hash index không hỗ trợ các truy vấn dãy (range query) hoặc tìm kiếm mẫu.
