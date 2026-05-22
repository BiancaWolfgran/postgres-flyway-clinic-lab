Projeto de estudo para versionamento de banco de dados PostgreSQL utilizando Flyway.

O objetivo é simular um ambiente profissional de evolução incremental de schema, aplicando boas práticas de migrations, modelagem relacional e integridade referencial.



## Tecnologias
- PostgreSQL
- Flyway
- DBeaver
- Git

## Migrations

- V1__create_patients.sql
- V2__create_doctors.sql
- V3__add_email_to_patients.sql
- V4__create_appointments.sql

```mermaid
erDiagram

    pacientes ||--o{ consultas : realiza
    medicos ||--o{ consultas : atende

    pacientes {
        int id
        string nome
        string cpf
        string email
    }

    medicos {
        int id
        string nome
        string crm
    }

    consultas {
        int id
        int paciente_id
        int medico_id
        datetime data_consulta
    }
```

## Como executar

1. Criar database PostgreSQL:

```sql
CREATE DATABASE clinica_db;
```

2. Configurar o arquivo flyway.conf

3. Executar migrations:

```bash
flyway migrate
```

## Aprendizados

- Versionamento de schema com Flyway
- Evolução incremental de banco de dados
- Integridade referencial com foreign keys
- Uso de migrations imutáveis
- Estruturação de ambientes reproduzíveis