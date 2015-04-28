# Cleaning CVS Meta Information
```sh
find . -type f | xargs grep "CVS Meta Information" > cvs_meta_info.list
```
This lists the files that need to be cleaned.
