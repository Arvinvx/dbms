# Varlık-İlişki Diyagramı

```mermaid
erDiagram
    users ||--o{ conversations : sahip
    conversations ||--o{ messages : icerir
    users {
        INT id PK
        VARCHAR username
        VARCHAR email
    }
    conversations {
        INT id PK
        INT user_id FK
        VARCHAR title
    }
    messages {
        INT id PK
        INT conversation_id FK
        VARCHAR content
    }
```

Bir kullanıcı birden fazla sohbet oluşturabilir. Bir sohbet birden fazla mesaj içerebilir.
