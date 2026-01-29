Get the md5sum of the database file
```sh
md5sum db_file
```


Update the convenience routines with a new md5 sum
```sh
sed -i "" "s/ref_md5 <- .*/ref_md5 <- 123/g" ./convenience_routines.R
```
