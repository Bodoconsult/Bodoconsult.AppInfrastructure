# Database installation for BodoWebReporting

BodoWebReporting is an app to create charts, tables and PDF reports for usage in conjunction with BodoCMS for creating static websites with reporting data.

BodoWebReporting is not a service. It is a simple console app and therefore easy to start from TaskScheduler.

# Prerequisites

BodoWebReporting is currently using a SqlServer database installable on SqlServer Express 2019 and later as minimum requirement.

Create a fresh database BodoWebReporting on the SqlServer (Express) you want to use.

# Create the required database entities

You can find the following SQL commands in the file SQLServer_Install.sql in the folder DB_Install. Run the SQL in your database BodoWebReporting i.e. from SSMS to create the required entities in the database.

