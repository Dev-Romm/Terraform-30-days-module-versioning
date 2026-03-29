#!/bin/bash
cat > index.html <<EOF
<h1>${web_message}. This is v1.</h1>
EOF
nohup busybox httpd -f -p ${server_port} &