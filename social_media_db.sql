CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE users(
user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
username VARCHAR(50) UNIQUE,
email VARCHAR(100) UNIQUE,
full_name VARCHAR(100),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts(
post_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
user_id UUID,
content TEXT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(user_id) REFERENCES users(user_id)
);

CREATE TABLE comments(
comment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
post_id UUID,
user_id UUID,
comment_text TEXT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(user_id) REFERENCES users(user_id),
FOREIGN KEY(post_id) REFERENCES posts(post_id)
);

CREATE TABLE likes(
like_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
post_id UUID,
user_id UUID,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(user_id) REFERENCES users(user_id),
FOREIGN KEY(post_id) REFERENCES posts(post_id)
);

INSERT INTO users(username,email,full_name)
VALUES
('patrick','mumo@gmail.com','Patrick Mumo'),
('lucas','githinji@gmail.com','Lucas Githinji'),
('mary','mwende@gmail.com','Mary Mwende'),
('peter','mwangi@gmail.com','Peter Mwangi'),
('victor','muthui@gmail.com','Victor Muthui');

SELECT * FROM users;

INSERT INTO posts(user_id,content)
VALUES
('3675f9fb-6d4e-4dd0-9cd1-0f95490f307c','Happy weekends'),
('ccb96014-23b0-4f6d-bb20-0e5725f2abfe','The sun is up'),
('fb39c10c-3ea2-42f1-a19b-c7031779a646','It is a calmy day today'),
('bd1aed0b-8042-48a3-abd4-51d00b1950e1','Happy evening'),
('ee5a0777-cadb-46f2-a777-3952554eef4b','A cute one'),
('3675f9fb-6d4e-4dd0-9cd1-0f95490f307c','Too hot'),
('fb39c10c-3ea2-42f1-a19b-c7031779a646','little bunny'),
('ee5a0777-cadb-46f2-a777-3952554eef4b','very cold');

SELECT * FROM posts;

INSERT INTO comments(post_id,user_id,comment_text)
VALUES
('4fea27a4-5257-485d-ab78-35598f5329d6','3675f9fb-6d4e-4dd0-9cd1-0f95490f307c','Very cute'),
('1a3b9b95-8366-47c4-8964-1ec9d4dbe7d3','ccb96014-23b0-4f6d-bb20-0e5725f2abfe','Nice one'),
('9c1a457b-b82a-4f01-ad2e-db4c408c9929','fb39c10c-3ea2-42f1-a19b-c7031779a646','You are handsome'),
('1e9b8b90-df03-4329-a068-a2d908ee4b2e','bd1aed0b-8042-48a3-abd4-51d00b1950e1','Smart one'),
('3d40c4f7-902f-4dce-a522-c10d79a90411','ee5a0777-cadb-46f2-a777-3952554eef4b','That is sharp'),
('4fea27a4-5257-485d-ab78-35598f5329d6','3675f9fb-6d4e-4dd0-9cd1-0f95490f307c','Looking nice'),
('1a3b9b95-8366-47c4-8964-1ec9d4dbe7d3','ccb96014-23b0-4f6d-bb20-0e5725f2abfe','fantastic'),
('9c1a457b-b82a-4f01-ad2e-db4c408c9929','fb39c10c-3ea2-42f1-a19b-c7031779a646','That is classy'),
('1e9b8b90-df03-4329-a068-a2d908ee4b2e','bd1aed0b-8042-48a3-abd4-51d00b1950e1','A rich one'),
('3d40c4f7-902f-4dce-a522-c10d79a90411','ee5a0777-cadb-46f2-a777-3952554eef4b','Tha is cool');

SELECT * FROM comments;

INSERT INTO likes(post_id,user_id)
VALUES
('4fea27a4-5257-485d-ab78-35598f5329d6','3675f9fb-6d4e-4dd0-9cd1-0f95490f307c'),
('1a3b9b95-8366-47c4-8964-1ec9d4dbe7d3','ccb96014-23b0-4f6d-bb20-0e5725f2abfe'),
('9c1a457b-b82a-4f01-ad2e-db4c408c9929','fb39c10c-3ea2-42f1-a19b-c7031779a646'),
('1e9b8b90-df03-4329-a068-a2d908ee4b2e','bd1aed0b-8042-48a3-abd4-51d00b1950e1'),
('3d40c4f7-902f-4dce-a522-c10d79a90411','ee5a0777-cadb-46f2-a777-3952554eef4b'),
('4fea27a4-5257-485d-ab78-35598f5329d6','3675f9fb-6d4e-4dd0-9cd1-0f95490f307c'),
('1a3b9b95-8366-47c4-8964-1ec9d4dbe7d3','ccb96014-23b0-4f6d-bb20-0e5725f2abfe'),
('9c1a457b-b82a-4f01-ad2e-db4c408c9929','fb39c10c-3ea2-42f1-a19b-c7031779a646'),
('1e9b8b90-df03-4329-a068-a2d908ee4b2e','bd1aed0b-8042-48a3-abd4-51d00b1950e1'),
('3d40c4f7-902f-4dce-a522-c10d79a90411','ee5a0777-cadb-46f2-a777-3952554eef4b');

SELECT * FROM likes;

SELECT * FROM posts WHERE user_id ='3675f9fb-6d4e-4dd0-9cd1-0f95490f307c';

SELECT * FROM users WHERE username LIKE 'p%';

SELECT * FROM posts WHERE  created_at >'2026-11-27 11:58:53.007032';

SELECT * FROM posts ORDER BY created_at DESC;

SELECT COUNT(*) As registered_users from users;

SELECT COUNT(*) As posts from posts;

SELECT COUNT(*) As comments from comments;




