# Privilege Matrix (Lab Design)

| Role | Connect | Read admission | Insert | Update | Delete | Admin / create objects |
|---|---:|---:|---:|---:|---:|---:|
| DBA operations | Yes | As needed | As needed | As needed | Controlled | Operational tasks only; superuser kept separate |
| Developer | Yes | Approved | In dev/test | In dev/test | In dev/test | Development schema only |
| Application service | Yes | Required | Required | Required | Only if app needs it | No |
| Admission manager | Yes | Yes | Yes | Yes | Usually no | No |
| Admission executive | Yes | Limited | Yes | Limited | No | No |
| Reporting analyst | Yes | Approved views | No | No | No | No |
| Audit team | Yes | Approved audit objects | No | No | No | No |

This is a planning matrix, not an automatic grant script. Confirm actual business requirements, then implement and test. PostgreSQL database CONNECT, schema USAGE, table privileges and sequence privileges may all be needed for a working application.
