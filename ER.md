# ER図

```mermaid
erDiagram

    TERMS ||--o{ TAG_TERMS : ""
    TAGS ||--o{ TAG_TERMS : ""

    TERMS {
        bigint id PK
        string term
        text description
    }

    TAGS {
        bigint id PK
        string name
    }

    TAG_TERMS {
        bigint id PK
        bigint term_id FK
        bigint tag_id FK
    }
```