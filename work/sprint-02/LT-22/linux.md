sudo setfacl -m u:vscode:rw /opt/pm01-s2/status.txt
getfacl /opt/pm01-s2/status.txt

# file: opt/pm01-s2/status.txt
# owner: root
# group: root
user::rw-
user:vscode:rw-
group::r--
mask::rw-
other::r--