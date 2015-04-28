Reference: [cvs2git](http://cvs2svn.tigris.org/cvs2git.html) [cvs2git](http://www.mcs.anl.gov/~jacob/cvs2svn/cvs2git.html)


*Confirm instructions from website above* 

1. Copy CVS directory from server

```bash
    #!/bin/bash
    
    mkdir -p cvs_repo/graphics/ssa1/ 
    cd cvs_repo/ 
    rsync -avz --stats --progress -h USER@cvs_server:/project/mm/cvs/CVSROOT ./ 
    cd cvs_repo/graphics/ssa1/ 
    rsync -avz --stats --delete --progress -h USER@cvs_server:/project/mm/cvs/graphics/ssa1/source ./ 
```
	
3. run script: [run.sh (wiki version)](/gorgonCryoEM/gorgon.git/wiki/run.sh)
4. follow instructions for ```git fast-import```, see [here](http://cvs2svn.tigris.org/cvs2git.html)
```bash
	mkdir Gorgon.git
	cd Gorgon.git
	git init --bare
	cat ../cvs2svn-tmp/git-blob.dat ../cvs2svn-tmp/git-dump.dat | git fast-import
```
5. Check history
	* ```gitk --all &```
6. Clone, so repo can be uploaded to new git server
```
	cd topdir
	mkdir git_working_dir
	cd git_working_dir
	git clone ../Gorgon.git .
```
7. Copy branches
``` for remote in `git branch -r`; do git branch --track ${remote#*/} $remote; done ```
8. Pull all branches
        ```git pull --all```
1. make new repository online ```git@bitbucket.org:gorgonCryoEM/gorgon.git```
1. ```git remote add origin git@bitbucket.org:gorgonCryoEM/gorgon.git```
1. ```git push -u origin --all # pushes up the repo and its refs for the first time```
1. ```git push -u origin --tags # pushes up any tags```
