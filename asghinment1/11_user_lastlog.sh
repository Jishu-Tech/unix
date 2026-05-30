k
#!/bin/bash

echo "===== CURRENTLY LOGGED IN USERS ====="
whoami

echo ""

echo ""
last $(whoami) | grep -v "still" | head - 5


