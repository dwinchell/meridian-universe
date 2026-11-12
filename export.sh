#!/bin/bash
set -x

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null & pwd )
OUTFILE="${SCRIPT_DIR}/export.out"

echo ${SCRIPT_DIR}

rm "${OUTFILE}"
touch "${OUTFILE}"

for f in $(find "${SCRIPT_DIR}" -name *.txt); do
	echo ==== $f ==== >> "${OUTFILE}"
	cat $f >> "${OUTFILE}"
	echo ======== >> "${OUTFILE}"
	echo >> "${OUTFILE}"
done
