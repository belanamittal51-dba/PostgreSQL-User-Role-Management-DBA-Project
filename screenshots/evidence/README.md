# PNG Evidence — Capture your own lab output

Existing assignment PNGs in the repository root are preserved. Add new screenshots here after running the lab yourself.

## Recommended screenshot sequence
| Name | Show |
|---|---|
| 01-linux-postgres-version.png | OS release, hostname, psql version and PostgreSQL service |
| 02-admission-lab-created.png | admission_lab database, schema and sample tables |
| 03-login-and-group-roles.png | `\\du` showing LOGIN accounts and NOLOGIN groups |
| 04-membership-and-privileges.png | membership query and `\\dp` |
| 05-analyst-select-allowed.png | actual reporting_analyst SELECT result |
| 06-analyst-insert-denied.png | expected permission-denied INSERT |
| 07-manager-update-test.png | approved manager operation in lab |
| 08-grant-revoke-proof.png | revoke, access test and restored grant |
| 09-final-task-summary.png | completed tasks and learning summary |

## Capture on Windows / MobaXterm
1. Run a task in terminal/psql.
2. Keep command and result visible together.
3. Use Windows Snipping Tool (Win+Shift+S).
4. Save as PNG using names above.
5. Ensure no password, private key, AWS secret, real student data or sensitive detail is visible.
6. Upload only genuine output from your own lab.

Do not fake terminal results. Screenshots are evidence, not decoration.
