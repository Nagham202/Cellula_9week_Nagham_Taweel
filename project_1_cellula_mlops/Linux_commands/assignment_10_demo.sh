#!/bin/bash
# Assignment 10 - runs file_checker.sh on a few test cases

cd "$(dirname "$0")"

# test files go in /tmp because the Mac shared folder doesn't report real Linux permissions
rm -rf /tmp/checker_demo
mkdir -p /tmp/checker_demo/project/.config
printf "line one\nline two\nline three\n" > /tmp/checker_demo/notes.txt
chmod 644 /tmp/checker_demo/notes.txt
printf '#!/bin/bash\necho hi\n' > /tmp/checker_demo/run.sh
chmod 755 /tmp/checker_demo/run.sh
echo "secret" > /tmp/checker_demo/private.txt
chmod 600 /tmp/checker_demo/private.txt
touch /tmp/checker_demo/project/main.py /tmp/checker_demo/project/.env
mkdir -p /tmp/checker_demo/project/src

# a normal user, so we can see a file that is not readable or writable
id -u tester > /dev/null 2>&1 || useradd -m tester
cp file_checker.sh /tmp/checker_demo/file_checker.sh

echo "===== Run 1: a text file (644)"
echo "/tmp/checker_demo/notes.txt" | bash /tmp/checker_demo/file_checker.sh

echo
echo "===== Run 2: a script (755)"
echo "/tmp/checker_demo/run.sh" | bash /tmp/checker_demo/file_checker.sh

echo
echo "===== Run 3: a directory with hidden entries (.env and .config)"
echo "/tmp/checker_demo/project" | bash /tmp/checker_demo/file_checker.sh

echo
echo "===== Run 4: root's private file (600), checked by the normal user 'tester'"
su tester -c 'echo "/tmp/checker_demo/private.txt" | bash /tmp/checker_demo/file_checker.sh'

echo
echo "===== Run 5: a path that does not exist"
echo "/tmp/checker_demo/missing.txt" | bash /tmp/checker_demo/file_checker.sh
