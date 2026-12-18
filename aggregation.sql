SELECT COUNT(*) FROM users;

-- content is the text inside each message

SELECT AVG(LENGTH(content)) FROM messages;

SELECT SUM(LENGTH(content)) FROM messages;

SELECT MIN(LENGTH(content)) FROM messages; -- length of the shortest message

SELECT MAX(LENGTH(content)) FROM messages;

SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id;

SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id HAVING COUNT(*) > 1;

-- Counts how many messages each conversation contains

SELECT conversations.id, conversations.title, COUNT(messages.id) AS message_count
FROM conversations
LEFT JOIN messages ON conversations.id = messages.conversation_id
GROUP BY conversations.id, conversations.title
ORDER BY conversations.id;
