# ER図

```mermaid
erDiagram
    TERMS ||--o{ CURRICULUM_TERMS : ""
    CURRICULUMS ||--o{ CURRICULUM_TERMS : ""

    TERMS ||--o{ TAG_TERMS : ""
    TAGS ||--o{ TAG_TERMS : ""

    TERMS {
        bigint id PK
        string term
        text description
    }

    CURRICULUMS {
        bigint id PK
        string curriculum_name
        string task_name
        string course
    }

    TAGS {
        bigint id PK
        string name
    }

    CURRICULUM_TERMS {
        bigint id PK
        bigint term_id FK
        bigint curriculum_id FK
    }

    TAG_TERMS {
        bigint id PK
        bigint term_id FK
        bigint tag_id FK
    }
```