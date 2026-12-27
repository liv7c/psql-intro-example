-- +goose Up
INSERT INTO users(name, email) VALUES 
  ('peter', 'peter@example.com'),
  ('kate', 'kate@example.com');

INSERT INTO tags (name) VALUES
    ('fiction'),
    ('modernism'),
    ('essay'),
    ('feminism'),
    ('art history'),
    ('psychology'),
    ('poetry');

INSERT INTO books (title, author, published_year, added_by)
SELECT v.title, v.author, v.published_year, u.id
FROM (VALUES
    ('Mrs Dalloway',         'Virginia Woolf', 1925, 'peter@example.com'),
    ('To the Lighthouse',    'Virginia Woolf', 1927, 'peter@example.com'),
    ('Orlando',              'Virginia Woolf', 1928, 'kate@example.com'),
    ('A Room of One''s Own', 'Virginia Woolf', 1929, 'peter@example.com'),
    ('The Waves',            'Virginia Woolf', 1931, 'peter@example.com'),
    ('The Story of Art',     'E. H. Gombrich', 1950, 'kate@example.com'),
    ('Ariel',                'Sylvia Plath',   1965, 'kate@example.com')
) AS v(title, author, published_year, email)
JOIN users u ON u.email = v.email;

INSERT INTO book_tags (book_id, tag_id)
SELECT b.id, t.id
FROM (VALUES 
  ('Mrs Dalloway',         'fiction'),
  ('Mrs Dalloway',         'modernism'),
  ('To the Lighthouse',    'fiction'),
  ('To the Lighthouse',    'modernism'),
  ('Orlando',              'fiction'),
  ('Orlando',              'modernism'),
  ('Orlando',              'feminism'),
  ('A Room of One''s Own', 'essay'),
  ('A Room of One''s Own', 'feminism'),
  ('The Waves',            'fiction'),
  ('The Waves',            'modernism'),
  ('The Story of Art',     'art history'),
  ('Ariel',                'poetry')
) AS v(title, tag)
JOIN books b ON b.title = v.title
JOIN tags t ON t.name = v.tag;

-- +goose Down
TRUNCATE book_tags, books, tags, users RESTART IDENTITY;