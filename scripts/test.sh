#!/bin/bash

set -e 
echo "testing application..."
test -f app/index.html 

grep -q "welcome to My DevOps project " app/index.html

echo "Application test passed!"
