#!/bin/bash

cd /workbench
laravel new $1
cd $1
patch -p1 < /vilt-utils/static-port.patch
