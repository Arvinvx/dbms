-- Toplam kullanıcı sayısı
SELECT COUNT(*) FROM users;
-- Ortalama mesaj uzunluğu
SELECT AVG(LENGTH(content)) FROM messages;
-- Toplam mesaj uzunluğu
SELECT SUM(LENGTH(content)) FROM messages;
-- En kısa mesaj uzunluğu
SELECT MIN(LENGTH(content)) FROM messages;
-- En uzun mesaj uzunluğu
SELECT MAX(LENGTH(content)) FROM messages;
-- Kullanıcı başına sohbet sayısı
SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id;
-- Birden fazla sohbeti olan kullanıcılar
SELECT user_id, COUNT(*) FROM conversations GROUP BY user_id HAVING COUNT(*) > 1;

-- Sohbet başına mesaj sayısı (boş sohbetler dahil)
SELECT c.id, c.title, COUNT(m.id) AS message_count
FROM conversations c
LEFT JOIN messages m ON c.id = m.conversation_id
GROUP BY c.id, c.title
ORDER BY c.id;
