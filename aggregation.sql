SELECT COUNT(*) FROM users;

SELECT AVG(LENGTH(content)) FROM messages;

SELECT SUM(LENGTH(content)) FROM messages;

SELECT MIN(LENGTH(content)) FROM messages;

SELECT MAX(LENGTH(content)) FROM messages;

SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id;

SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id HAVING COUNT(*) > 1;

SELECT c.id, c.title, COUNT(m.id) AS message_count
FROM conversations c
LEFT JOIN messages m ON c.id = m.conversation_id
GROUP BY c.id, c.title
ORDER BY c.id;
