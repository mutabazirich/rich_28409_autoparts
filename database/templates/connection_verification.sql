
SELECT USER AS connected_user FROM dual;

SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS current_container
FROM dual;

SELECT SYS_CONTEXT('USERENV', 'SERVICE_NAME') AS current_service
FROM dual;

SELECT instance_name, status
FROM v$instance;
