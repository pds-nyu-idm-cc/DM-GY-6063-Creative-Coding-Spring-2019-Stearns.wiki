#!/bin/bash

echo "[*] Switching to master, fetching changes."

git checkout master
git pull

echo "[*] Checking out branches and merging any changes."

for i in $(git branch | grep -v 'master'); do
	git checkout $i

	if [ ! $? -eq 0 ]; then
		echo "[!] Something's wrong. See Git error message."
		exit $?
	fi
	
	git pull
	git checkout master
	git merge $i
	git push
done	

echo "[*] Pushing new changes."

git add -A
git commit -am "updates $DATE"
git push

exit 0