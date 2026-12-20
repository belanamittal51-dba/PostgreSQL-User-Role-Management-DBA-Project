# PostgreSQL User, Role, Privilege Management & Security DBA Project

**Beginner-to-intermediate practical project** using AWS EC2, Amazon Linux 2023, MobaXterm, PostgreSQL 17 and psql.

## Main project link
**Canonical source repository:** https://github.com/belanamittal51-dba/PostgreSQL-User-Role-Management-DBA-Project

Keep GitHub as the main source of truth. Other platform links let you open or import project materials; they do not automatically synchronize changes.

## Project objectives
- Design secure PostgreSQL group-role and individual-login architecture.
- Understand LOGIN vs NOLOGIN, role membership, inheritance and least privilege.
- Grant and revoke database, schema, table and sequence privileges.
- Set up application and employee access patterns.
- Review pg_hba.conf and SCRAM authentication safely.
- Monitor sessions and verify effective permissions.
- Audit powerful roles, password expiry and Row-Level Security (RLS).
- Diagnose common access errors and document evidence.

## Repository contents
- `commands/` — ordered SQL practicals and Linux commands.
- `docs/project-overview.md` — project scenario, prerequisites and learning outcomes.
- `docs/role-design.md` — role architecture and responsibilities.
- `docs/privilege-matrix.md` — access matrix for company admission system.
- `docs/execution-guide.md` — step-by-step MobaXterm/EC2 execution and verification.
- `notebooks/PostgreSQL_Role_Management_DBA_Project.ipynb` — overview notebook for Colab/Kaggle.
- `screenshots/evidence/README.md` — checklist for adding your own real screenshots.
- Add your editable Word guide under `docs/` and your own evidence ZIP under `docs/` or release assets.

## Lab environment
Suggested beginner lab: AWS EC2 Amazon Linux 2023 or Ubuntu, PostgreSQL 17, MobaXterm SSH, psql. Keep the lab database isolated and use sample data only.

### Amazon Linux 2023 quick setup
```bash
cat /etc/os-release
hostname
hostname -I
lscpu
free -h
df -h
sudo dnf update -y
sudo dnf list 'postgresql17*'
sudo dnf install -y postgresql17 postgresql17-server
psql --version
sudo postgresql-setup --initdb
sudo systemctl enable --now postgresql
sudo systemctl status postgresql
sudo -iu postgres psql
```

### Ubuntu quick setup
```bash
sudo apt update
sudo apt install -y postgresql postgresql-client
psql --version
sudo systemctl enable --now postgresql
sudo systemctl status postgresql
sudo -u postgres psql
```

## Execute the practical
1. Connect to your Linux EC2 instance using MobaXterm.
2. Confirm PostgreSQL service is active and connect as the PostgreSQL administrator.
3. Create the practice database and sample schema using the SQL files in `commands/`.
4. Run task files in the documented order; use a test database, not production.
5. Verify roles with `\\du`, databases with `\\l`, table grants with `\\dp`, and sessions with the provided queries.
6. Test access by connecting as the individual test roles and confirm expected allowed/denied operations.
7. Save your actual screenshots in `screenshots/evidence/`.

## Open/import on other platforms
| Platform | How to use this project |
|---|---|
| Google Colab | [Open notebook from GitHub](https://colab.research.google.com/github/belanamittal51-dba/PostgreSQL-User-Role-Management-DBA-Project/blob/main/notebooks/PostgreSQL_Role_Management_DBA_Project.ipynb) |
| Kaggle | [Open Kaggle Notebooks](https://www.kaggle.com/code) → Create New Notebook → import the notebook from this repo. |
| GitLab | [Import project](https://gitlab.com/projects/new#import_project) → Repository by URL → paste this GitHub URL. |
| Bitbucket | [Import repository](https://bitbucket.org/repo/import) → paste this GitHub URL and follow prompts. |
| Google Drive | [Open Drive](https://drive.google.com/) → create a project folder and upload your Word guide / ZIP; add this GitHub URL to a link document. |

Sign in to each platform and complete its own import/upload steps. These links do not mean those accounts are connected or files automatically mirrored.

## Security
- Allow SSH TCP 22 from your own IP only.
- Never expose PostgreSQL port publicly; use private networking or a tightly restricted trusted IP for remote lab access.
- Never commit passwords, tokens, AWS keys, .pem files or unredacted connection strings.
- Use NOLOGIN group roles and least privilege; avoid SUPERUSER for ordinary users or app accounts.
- SQL files use clearly labeled lab/sample accounts. Set passwords interactively or securely outside GitHub.
- Screenshots must be your own current lab output; do not upload fabricated or sensitive evidence.

## Evidence checklist
- Linux/EC2 environment and PostgreSQL version
- PostgreSQL service status and psql connection
- Role architecture and LOGIN/NOLOGIN attributes
- Database/schema/table grants and privilege matrix
- Successful read-only and permitted write tests
- Expected denied-operation test
- pg_hba validation and session monitoring
- Role security audit and RLS policy test

**Important:** GitHub, Colab and Kaggle store project materials; PostgreSQL commands must run on your EC2/Linux lab or another PostgreSQL server.
