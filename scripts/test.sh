#!/bin/bash

set -e

echo "Testing application..."

if [ ! -f app/index.html ]; then
    echo "HTML file not found!"
    exit 1
fi

if grep -q "Welcome to My DevOps Project" app/index.html; then
    echo "Application content verified!"
else
    echo "Application content not found!"
    exit 1
fi

echo "Application test passed!"
