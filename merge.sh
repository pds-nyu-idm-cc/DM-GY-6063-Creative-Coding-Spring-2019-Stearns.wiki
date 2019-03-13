#!/bin/bash

echo "[*] Switching to master, fetching changes."

git checkout master
git pull origin master

echo "[*] Checking out branches and merging any changes."

for i in $(git branch | grep -v 'master'); do
	git checkout $i

	if [ ! $? -eq 0 ]; then
		echo "[!] Something's wrong. See Git error message."
		exit $?
	fi
	
	git pull origin $i
	git checkout master
	git merge $i
	git push origin master
done	

echo "[*] Publishing new changes."

git add -A
git commit -am "updates $DATE"
git push origin master

exit 0
