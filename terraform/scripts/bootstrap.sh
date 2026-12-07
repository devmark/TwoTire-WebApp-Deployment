#!/bin/bash

exec > >(tee -a /var/log/bootstrap.log) 2>&1

echo "Bootstrap script started at $(date)"

export DEBIAN_FRONTEND=noninteractive

apt-get update -y

apt-get install -y \
    python3 \
    python3-pip \
    ansible \
    unzip \
    curl \

timedatectl set-timezone UTC

touch /var/log/bootstrap.log

echo "Bootstrap script completed at $(date)"