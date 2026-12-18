CREATE TABLE users (
    id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100)
);
CREATE TABLE conversations (
    id INT PRIMARY KEY,
    user_id INT,
    title VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE messages (
    id INT PRIMARY KEY,
    conversation_id INT,
    content VARCHAR(500),
    FOREIGN KEY (conversation_id) REFERENCES conversations(id)
);
