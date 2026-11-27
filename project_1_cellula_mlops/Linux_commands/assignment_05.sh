#!/bin/bash
# Assignment 05 - Permissions and Links Laboratory

cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# start fresh, links can't be created twice with the same name
rm -rf SecurityLab

# a SecurityLab folder with public.txt, private.txt and script.sh
mkdir -p SecurityLab
cd SecurityLab
echo "This file can be read by everyone." > public.txt
echo "Only the owner should see this." > private.txt
printf '#!/bin/bash\necho "Hello from script.sh"\n' > script.sh

# public.txt 644, private.txt 600, script.sh 755
chmod 644 public.txt
chmod 600 private.txt
chmod 755 script.sh

# show the permissions in long listing format
echo "--- Permissions after numeric chmod"
ls -l

# private.txt with symbolic notation: owner read+write, everyone else nothing
chmod u=rw,go= private.txt
echo "--- private.txt after symbolic chmod"
ls -l private.txt

# symbolic link script_link -> script.sh
ln -s script.sh script_link

# hard link public_backup -> public.txt
ln public.txt public_backup

# compare the inode numbers (first column)
echo "--- Inode numbers"
ls -li

# inspect the links
echo "--- Where script_link points"
readlink script_link

echo "--- Running the script through the symbolic link"
./script_link

echo "--- public_backup has the same content as public.txt"
cat public_backup

echo "--- Link count of public.txt (2 = two names for the same file)"
stat -c "%n: inode %i, links %h" public.txt public_backup
