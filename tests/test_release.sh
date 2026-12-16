
#!/bin/bash

echo "Starting Release Guardian Test..."

test_output=$(printf "Test Developer\nDemo App\n1.0\n1\n" | bash guardian.sh 2>/dev/null)

if [[ "$test_output" == *"Application Version Accepted : 9.9"* ]] && 
   [[ "$test_output" == *"Selected Environment: Development"* ]]; then

    echo "TEST PASSED: Release Guardian is working correctly!"

else
    echo "TEST FAILED: Expected output was not found."
    echo "$test_output"
    exit 1
fi
