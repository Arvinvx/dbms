SELECT COUNT(*) FROM users;

SELECT AVG(LENGTH(content)) FROM messages;

SELECT SUM(LENGTH(content)) FROM messages;

SELECT MIN(LENGTH(content)) FROM messages;

SELECT MAX(LENGTH(content)) FROM messages;

SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id;

SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id HAVING COUNT(*) > 1;

SELECT conversations.id, conversations.title, COUNT(messages.id) AS message_count
FROM conversations
LEFT JOIN messages ON conversations.id = messages.conversation_id
GROUP BY conversations.id, conversations.title
ORDER BY conversations.id;
