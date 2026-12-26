\getenv migrator_password MIGRATOR_PASSWORD
\getenv reader_password READER_PASSWORD

CREATE ROLE migrator LOGIN PASSWORD :'migrator_password';
CREATE ROLE reader LOGIN PASSWORD :'reader_password';

ALTER DATABASE bookshelf OWNER TO migrator;

REVOKE ALL ON DATABASE bookshelf FROM PUBLIC;
GRANT CONNECT ON DATABASE bookshelf TO reader;