#!/bin/bash

cat /etc/hosts | while read ip name
do
    nslookup "$name" | grep -q "$ip" || echo "Bogus IP for $name in /etc/hosts!"
done
