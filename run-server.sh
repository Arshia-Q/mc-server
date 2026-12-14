#!/bin/sh


# Create ./data dir for mounting
# the /server folder


if [ ! -d "./data" ]
then
  mkdir data
fi

podman compose up --build
