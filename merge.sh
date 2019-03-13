#!/bin/bash

branch="$(git branch | grep \* | grep -o master)"

if [ $branch != "master" ]; then
	echo "[*] Switching to master branch"
	git checkout master
fi

echo "[*] Fetching changes from origin/master."

git pull origin master

echo "[*] Checking out branches and merging any changes."

for i in $(git branch | grep -v 'master'); do
	git checkout $i

	if [ ! $? -eq 0 ]; then
		echo "[!] Something went wrong. See Git error message(s)."
		exit $?
	fi
	
	git pull origin $i
	git checkout master
	git merge $i
	#git push origin master
done	

echo "[*] Publishing new changes."

git add -A
git commit -am "updates $DATE"
git push origin master

exit 0
