#!/bin/sh


set -e

PAPER_DOWNLOAD_LINK="https://fill-data.papermc.io/v1/objects/7b1ede07ecd07adea3b6fa1f6438a4e05c9ad7884306f9f91529e702be66c425/paper-26.3-277.jar"



run_server() {
  cd /server

  sudo -u minecraft sh -c 'exec java -Xmx2G -Xms2G -jar "./paper.jar" nogui'

}

initialize() {
  # making something to initialize the
  # container if it's not
  if [ ! -d "/server" ]
  then
    mkdir /server
  fi
  cd /server
  unset http_proxy https_proxy
  export http_proxy="socks5h://host.containers.internal:10809"
  export https_proxy="socks5h://host.containers.internal:10809"
  useradd -m minecraft
  chown -R minecraft:minecraft /server

#  if [ ! -f "/server/paper.jar" ]
#  then
  curl -fSL "$PAPER_DOWNLOAD_LINK" -o "./paper.jar"
#  fi
#
  sudo -u minecraft java -Xmx2G -Xms2G -jar "./paper.jar" nogui

  sed -i 's/false/TRUE/g' eula.txt
  sed -i 's/\(online-mode\)=true/\1=false/g' server.properties
  if [ -f "./server.properties" ]
  then
    touch .initalized
  fi

}

if [ ! -f "/server/.initialized" ]
then
  initialize
fi

run_server
