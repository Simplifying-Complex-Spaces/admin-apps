#!/bin/bash
notebook_dir="./notebooks/"
data_dir="./_data/"
param_file_prefix='convenience_routines'
logging_enabled=1

# We're expecting exacly one parameter, the name of the database, and
# that it ends in .db
if [[ "${#}" -ne 1 ]]; then
  echo "Usage: update_hash.sh db_name.db"
  exit 0 
elif [[ ${1} != *.db ]]; then
  echo "Enter a valid .db name"
  exit 1
fi

# Get the md5 checksum of the database file; it's in the first field of output
echo ${data_dir}${1}
my_sum=`md5sum  ${data_dir}${1} | cut -d ' ' -f1` 

if [[ ${logging_enabled} -eq 1 ]]; then 
  printf "Database name is %s and hash is %s \\n" ${1} ${my_sum}
fi

# Get the files with db information and cast the result as an array
db_param_files=(`ls ${notebook_dir}${param_file_prefix}*`)
printf 'db_param_files: %s\n' "${db_param_files[@]}"

# Iterate through each file that startswith the param_file_prefix
for my_file in "${db_param_files[@]}"
do
  printf "\tProcessing %s\\n" ${my_file} 
  # update the db_name and the hash
  # Handle R pattern
  sed "s/db_name <- .*/db_name <- '${1}'/g" ${my_file} > ${my_file}_tmp1
  sed "s/md5_val <- .*/md5_val <- '${my_sum}'/g" ${my_file}_tmp1 > ${my_file}_tmp2
  # Handle Python pattern
  sed "s/db_name = .*/db_name = '${1}'/g" ${my_file} > ${my_file}_tmp1
  sed "s/md5_val = .*/md5_val = '${my_sum}'/g" ${my_file}_tmp1 > ${my_file}_tmp2
  mv ${my_file}_tmp2 ${my_file} 
  rm ${my_file}_tmp1
done
