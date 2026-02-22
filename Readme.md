# Administrative scripts staging

This is the staging area for any administrative routines to update the environment. 

## Updating the database and related metadata
After updating the database locally and renaming in in the convention YYYYMMDD_dbname.db, and uploading to the file share location (GCP, AWS, Azure, local fileshare, etc.), update the convenience routines as follows:
```shell
./_admin/update_db_version.sh ./_data/YYYYMMDD_dbname.db
```