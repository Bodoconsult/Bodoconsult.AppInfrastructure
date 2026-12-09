# Database installation for BodoCms

BodoCms is an app creating static websites based on a local folder structure and some info from its database.

BodoCms is not a service. It is a simple console app and therefore easy to start from TaskScheduler.

# Prerequisites

BodoCms is currently using a SqlServer database installable on SqlServer Express 2019 and later as minimum requirement.

Create a fresh database BodoCms on the SqlServer (Express) you want to use.

# Create the required database entities

You can find the following SQL commands in the file SQLServer_Install.sql in the folder DB_Install. Run the SQL in your database BodoCms i.e. from SSMS to create the required entities in the database.

