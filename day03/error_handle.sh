#!/bin/bash

create_directory(){
mkdir demo

}

if ! create_directory; then
	echo "the code is being exited as directory already exist"
	exit 1
fi

echo "this should not work because code is interrupted"
