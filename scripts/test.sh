#!/bin/bash

set -e 
echo "testing application..."
test -f app/index.html 

grep -q "Welcome to My DevOps project " app/index.html

echo "Application test passed!"
