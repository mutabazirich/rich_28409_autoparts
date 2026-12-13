# Oracle Database 21c — Environment Verification Checklist

This is a checklist, not a setup script. 

## Before project PDB creation

1. Open Command Prompt.
2. Run `sqlplus / as sysdba`.
3. Run:

```sql
SELECT instance_name, status FROM v$instance;
SHOW PDBS;
SELECT name, open_mode FROM v$pdbs;
```

4. Check the listener in a separate Command Prompt:

```bat
lsnrctl status
```

5. Record the actual listener port and registered services.
6. Confirm you are connected as SYSDBA to the correct CDB before running any CDB-level command.
7. Do not create the project PDB until the required naming convention has been calculated and checked against the 30-character limit. Which has already been done.

