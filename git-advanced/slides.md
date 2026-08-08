---
theme: seriph
background: https://cdn.jsdelivr.net/gh/slidevjs/slidev-covers@main/static/_eObctVlXn4.webp
title: Git Advanced, Github
info: IPWorkshop 2026
class: text-center
drawings:
  persist: false
transition: slide-left
comark: true
duration: 35min
---

# Git Advanced + Github

How to not break production!

---
layout: cover
---

# Section 1: Git Advanced
## Working in a <span v-mark.underline.red>Team</span>

---

# Reminder: Commiting

<div class="relative">
  <div class="absolute inset-0" v-click.hide=1>
  
  ```mermaid
  gitGraph
    commit id: "Initial Commit"
  ```

  ```bash
  git init
  git commit -m "Initial commit"
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">
  
  ```mermaid
  gitGraph
    commit id: "Initial Commit"
    commit id: "Feature 1"
  ```

  ```bash
  git init
  git commit -m "Initial commit"
  git commit -m "Feature 1"
  ```

  </div>


  <div class="absolute inset-0" v-click="[2,3]">
  
  ```mermaid
  gitGraph
    commit id: "Initial Commit"
    commit id: "Feature 1"
    commit id: "Feature 2"
  ```

  ```bash
  git init
  git commit -m "Initial commit"
  git commit -m "Feature 1"
  git commit -m "Feature 2"
  ```

  </div>

  <div class="absolute inset-0" v-click="[3,4]">

  ```mermaid
  gitGraph
    commit id: "Initial Commit"
    commit id: "Feature 1"
    commit id: "Feature 2"
    branch dev    
    commit type:REVERSE id:" "
  ```

  ```bash
  git init
  git commit -m "Initial commit"
  git commit -m "Feature 1"
  git commit -m "Feature 2"
  git checkout -b dev
  ```

  </div>

  <div class="absolute inset-0" v-click="[4,5]">

  ```mermaid
  gitGraph
    commit id: "Initial Commit"
    commit id: "Feature 1"
    commit id: "Feature 2"
    branch dev    
    commit id: "Dev 1"
  ```

  ```bash
  git init
  git commit -m "Initial commit"
  git commit -m "Feature 1"
  git commit -m "Feature 2"
  git checkout -b dev
  git commit -m "Dev 1"
  ```

  </div>

  <div class="absolute inset-0" v-click="[5,6]">

  ```mermaid
  gitGraph
    commit id: "Initial Commit"
    commit id: "Feature 1"
    commit id: "Feature 2"
    branch dev    
    commit id: "Dev 1"
    commit id: "Dev 2"
  ```

  ```bash
  git init
  git commit -m "Initial commit"
  git commit -m "Feature 1"
  git commit -m "Feature 2"
  git checkout -b dev
  git commit -m "Dev 1"
  git commit -m "Dev 2"
  ```

  </div>

  <div class="absolute inset-0" v-click="6">

  ```mermaid
  gitGraph
    commit id: "Initial Commit"
    commit id: "Feature 1"
    commit id: "Feature 2"
    branch dev    
    commit id: "Dev 1"
    commit id: "Dev 2"
    checkout main
    commit id: "Parallel Work"
  ```

  ```bash
  git init
  git commit -m "Initial commit"
  git commit -m "Feature 1"
  git commit -m "Feature 2"
  git checkout -b dev
  git commit -m "Dev 1"
  git commit -m "Dev 2"
  git checkout main
  git commit -m "Parallel Work"
  ```

  </div>

</div>

---

# Remotes

- Remote servers to store your work
- Useful as backup
- Needed for working with multiple people
- Github, Gitlab, Gitea, Gerrit
  - These platforms also offer some sort of automation, permission management, and mechanism for merging (pull requests or PRs on Github; merge requests or MRs on Gitlab)


---
layout: two-cols
---

# Local Machine


<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
  ```

  ```bash
  git init
  git commit -m "C1"
  git commit -m "C2"
  ```
  
  </div>

  <div class="absolute inset-0" v-click="[1,2]">
  
  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
  ```

  ```bash
  git init
  git commit -m "C1"
  git commit -m "C2"
  git remote add my-remote <url>
  git push -u my-remote main
  ```
  
  </div>

  <div class="absolute inset-0" v-click="[2,3]">
  
  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
    commit id:"C3"
  ```

  ```bash
  git init
  git commit -m "C1"
  git commit -m "C2"
  git remote add my-remote <url>
  git push -u my-remote main
  git commit -m "C3"
  ```
  
  </div>

  <div class="absolute inset-0" v-click="[3,6]">
  
  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
    commit id:"C3"
  ```

  ```bash
  git init
  git commit -m "C1"
  git commit -m "C2"
  git remote add my-remote <url>
  git push -u my-remote main
  git commit -m "C3"
  git push
  ```
  
  </div>


  <div class="absolute inset-0" v-click="6">
  
  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
    commit id:"C3"
    commit id:"C4"
  ```

  ```bash
  git init
  git commit -m "C1"
  git commit -m "C2"
  git remote add my-remote <url>
  git push -u my-remote main
  git commit -m "C3"
  git push
  # Someone else commits...
  git pull
  ```
  
  </div>

</div>

::right::

# Remote (e.g. Github)

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">
  </div>

  <div class="absolute inset-0" v-click="[1,3]">

  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
  ```

  </div>

  <div class="absolute inset-0" v-click="[3,4]">

  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
    commit id:"C3"
  ```

  </div>

  <div class="absolute inset-0" v-click="[4,5]">

  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
    commit id:"C3"
  ```

  Someone else commits into this branch! 

  </div>

  <div class="absolute inset-0" v-click="5">

  ```mermaid
  gitGraph TB:
    commit id:"C1"
    commit id:"C2"
    commit id:"C3"
    commit id:"C4"
  ```

  Someone else commits into this branch! 

  </div>

</div>

---

# Remotes

You can have more than one remote!

- One for upstream
- One for your fork
- One for your colleague's fork
- One for ...

---
layout: center
---

# Reminder over, time for new stuff!

---

# Patch files

- When you make a commit, you are actually creating a new "patch"

```bash
just demo-1 && cd 1-patch-files
git diff
```

```diff
diff --git a/file.txt b/file.txt
index 55748f6..4a7fcb2 100644
--- a/file.txt
+++ b/file.txt
@@ -1,6 +1,6 @@
 Hello World!

-Hope you are having a wonderful day!
+Hope you are having a super-duper wonderful day!

 Signed,
 Eva
```

---

# Patch files

```bash
# Save your changes
$ git diff > my.patch

# Coworker gets your file, or to simulate that, we'll just reset our git
$ git restore .
$ git status
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        my.patch

nothing added to commit but untracked files present (use "git add" to track)
$ git apply ./my.patch
$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   file.txt

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        my.patch
```

---

# Patch files

Do we actually still use this?

Sometimes ...

They can be useful when you don't want to push - for example when experimenting with something and you want to share what you did with a colleague

But this does require sending over a file - a good alternative still is to create a branch and sending them the branch name

However, these files can still be useful in automated setups (see embassy turbo-wakers): https://github.com/embassy-rs/embassy/pull/1263

---

# Cherry-picking

- You have a commit you want in your branch
- Cherry-picking puts it on top of your current branch
- A bit more powerful than patch files, since you can resolve conflicts if there are any, instead of an instant failure. (Creates a 3-way merge, and deletes link to original commit after merging)

---

# Cherry-picking

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch my-branch
    commit id:"M1"
    commit id:"M2"
    checkout main
    branch colleague-branch
    commit id:"C1"
    commit id:"C2"
  ```

  ```bash
  # Setup above branches
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">
  
  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch my-branch
    commit id:"M1"
    commit id:"M2"
    checkout main
    branch colleague-branch
    commit id:"C1"
    commit id:"C2"
    checkout my-branch
    cherry-pick id:"C2"
  ```

  ```bash
  # Setup above branches
  git cherry-pick <hash of C2>
  # Solve conflicts, if any ...
  ```
  
  </div>

  <div class="absolute inset-0" v-click="2">
  
  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch my-branch
    commit id:"M1"
    commit id:"M2"
    checkout main
    branch colleague-branch
    commit id:"C1"
    commit id:"C2"
    checkout my-branch
    commit id:"C2 + resolutions"
  ```

  ```bash
  # Setup above branches
  git cherry-pick <hash of C2>
  # Solve conflicts, if any ...
  # Cherry-pick done!
  ```
  
  </div>

</div>

---

# Fast-Forward

- Usually happens by accident
- Can refer to simply pulling the newest changing and "fast-forwarding" your current local branch with new commits from upstream
- Can also refer to merging two branches, if one branch is strictly a continuation of the other

---

# Fast-Forward (pull)

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2" tag:"main" tag:"origin/main"
  ```

  ```bash
  # Setup above branch
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2" tag:"main"
    commit id:"A3" 
    commit id:"A4" tag:"origin/main" 
  ```

  ```bash
  # Setup above branch
  # Colleague pushes some changes
  git fetch
  ```

  </div>

  <div class="absolute inset-0" v-click="2">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    commit id:"A3" 
    commit id:"A4" tag:"main" tag:"origin/main" 
  ```

  ```bash
  # Setup above branch
  # Colleague pushes some changes
  git fetch
  git pull # by default fast-forwards
  # Or explicitly:
  git pull --ff-only
  ```

  </div>

</div>

---

# Fast-Forward (merge)

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch feature
    commit id:"A3"
    commit id:"A4"
  ```

  ```bash
  # Setup above branch
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    commit id:"A3"
    commit id:"A4"
    branch feature
    commit id:" " type:REVERSE
  ```

  ```bash
  # Setup above branch
  git checkout main
  git merge feature
  ```

  </div>

  <div class="absolute inset-0" v-click="2">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    commit id:"A3"
    commit id:"A4"
    branch feature
    commit id:" " type:REVERSE
  ```

  ```bash
  # Setup above branch
  git checkout main
  git merge feature
  ```

  Does the feature branch get modified? No!
  
  `main` and `feature` are just labels on commits!

  </div>

</div>

---
comark: true
---

# What are branches?

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  ---
  config:
    gitGraph:
      mainBranchName: history
  ---
  gitGraph:
    commit id:"A1"
    commit id:"A2" tag:"main"
    commit id:"A3"
    commit id:"A4" tag:"feature"
  ```

  ```bash
  # Setup above branch
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">

  ```mermaid
  ---
  config:
    gitGraph:
      mainBranchName: history
  ---
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    commit id:"A3"
    commit id:"A4" tag:"main" tag:"feature"
  ```

  ```bash
  # Setup above branch
  git checkout main
  git merge feature
  ```

  </div>

  <div class="absolute inset-0" v-click="2">

  ```mermaid
  ---
  config:
    gitGraph:
      mainBranchName: history
  ---
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    commit id:"A3"
    commit id:"A4" tag:"main" tag:"feature"
  ```

  ```bash
  # Setup above branch
  git checkout main
  git merge feature
  ```

  Fast-forward means we just move the `main` branch-tag forward to where the `feature` branch-tag is.

  <div class="px-4 py-1 m-0 rounded-lg bg-blue-500/10 border-l-4 border-blue-500 text-blue-600">
    <p class="font-bold m-0">Remember</p>
    <p class="m-0">Branches are actually just <b>pointers</b> to commits</p>
  </div>

  </div>

</div>

---

# Merging branches

- This is usually what you have done up to this point if you just didn't pay too much attention
- Merging keeps both histories - both the main and feature branch
- Creates a new type of commit: "the merge commit" or "the 3-way merge commit". This commit has 2 parents.
- It becomes unclear what the commit "before" the merge commit is. Chronological? Feature-branch first? Main-branch first?
- Good if you have many many many commits on your feature branch
- Good luck have fun trying to rebase or rewrite history with them

---

# Merging branches

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch feature
    commit id:"A3"
    commit id:"A4"
  ```

  ```bash
  # Setup above branch
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch feature
    commit id:"M1"
    commit id:"M2"
    checkout main
    commit id:"A3"
  ```

  ```bash
  # Setup above branch
  git checkout main
  git commit -m "A3"
  ```

  </div>

  <div class="absolute inset-0" v-click="[2,3]">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch feature
    commit id:"M1"
    commit id:"M2"
    checkout main
    commit id:"A3"
    merge feature
  ```

  ```bash
  # Setup above branch
  git checkout main
  git commit -m "A3"
  git merge feature
  # Resolve conflicts, if needed
  ```

  </div>

  <div class="absolute inset-0" v-click="3">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch feature
    commit id:"M1"
    commit id:"M2"
    checkout main
    commit id:"A3"
    merge feature
    commit id:"A4"
  ```

  ```bash
  # Setup above branch
  git checkout main
  git commit -m "A3"
  git merge feature
  # Resolve conflicts, if needed
  git commit -m "A4"
  ```

  </div>

</div>

---

# Rebasing

- Keep history liniar (but discards from "where" commits appears)
- Requires force-pushing
- Very useful to edit commit messages, to squash commits into a single commit (e.g. you commit **but not pushed** an API Key or added and then deleted a large file)
- Pain if you have a lot of commits -> keep your branches small, and squash things down to one commit before rebasing

---

# Rebasing

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    branch feature
    commit id:"M1"
    commit id:"M2"
    checkout main
    commit id:"A3"
  ```

  ```bash
  # Setup above branches
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    commit id:"A3"
    branch feature
    commit id:"M1"
    commit id:"M2"
  ```

  ```bash
  # Setup above branches
  git checkout feature # IMPORTANT - feature branch
  git rebase -i main # -i flags givess you an interactive editor
  # Resolve conflicts
  ```

  </div>

  <div class="absolute inset-0" v-click="2">

  ```mermaid
  gitGraph:
    commit id:"A1"
    commit id:"A2"
    commit id:"A3"
    commit id:"M1"
    commit id:"M2"
    branch feature
    commit id:" " type:REVERSE
  ```

  ```bash
  # Setup above branches
  git checkout feature # IMPORTANT - feature branch
  git rebase -i main # -i flags givess you an interactive editor
  # Resolve conflicts
  git checkout main
  git merge # fast-forward
  ```

  </div>

</div>

---

# Other rebase operations

- Pick (default) - take commit and use as-is
- Reword - edit commit message
- Squash - put changes into previous commit (or last 'pick' commit, if multiple commits are squashed at the same time)
- Drop - delete commit
- Edit (less used) - just like pick, but stops the rebasing process so you can do modification. Modifications are then ammended into the commit
- Break (less used) - break between operations, and lets you edit things, add commits in between, and anything you want. Quite similar to edit. 
- Others much less used

You can also:
- Reorder commits by moving the commit lines around
- Delete a commit by deleting its line. Same thing as drop, but less explicit.

---
layout: center
---

# So, what do I choose?
## Warning: personal opinion ahead

---

# Personal opinion

- Always create a branch you will be the only one to push commits on
  - Otherwise you will need to do merge conflicts between your local and remote
  - Never commit to main directly, always use PRs
- Commit however you want on your branch, do whatever
- When ready to merge, squash everything down to one commit
  - This lowers the amount of conflicts you need to resolve, as conflicts tend to bubble upwards
- Rebase on top of main/target branch
- Resolve conflicts
- Test
- Send PR

This keeps your history linear. (There is also a setting on GitHub to enforce your main branch to have linear history)

---

# Personal opinion

<div class="relative">

  <div class="absolute inset-0" v-click.hide="1">

  ```mermaid
  gitGraph:
    commit id:"A1"
    branch colleague order:2
    commit id:"C1"
    checkout main
    commit id:"A2"
    branch feature
    commit id:"M1"
    commit id:"M2"
    checkout main
    commit id:"A3"
  ```

  ```bash
  # Setup above branches
  ```

  </div>

  <div class="absolute inset-0" v-click="[1,2]">

  ```mermaid
  gitGraph:
    commit id:"A1"
    branch colleague order:2
    commit id:"C1"
    checkout main
    commit id:"A2"
    branch feature
    commit id:"M"
    checkout main
    commit id:"A3"
  ```

  ```bash
  # Setup above branches
  # Squash
  ```

  </div>

  <div class="absolute inset-0" v-click="[2,3]">

  ```mermaid
  gitGraph:
    commit id:"A1"
    branch colleague order:2
    commit id:"C1"
    checkout main
    commit id:"A2"
    commit id:"A3"
    branch feature
    commit id:"M"
  ```

  ```bash
  # Setup above branches
  # Squash
  # Rebase (and resolve conflicts)
  ```

  </div>

  <div class="absolute inset-0" v-click="3">

  ```mermaid
  gitGraph:
    commit id:"A1"
    branch colleague order:2
    commit id:"C1"
    checkout main
    commit id:"A2"
    commit id:"A3"
    commit id:"M"
    branch feature
    commit id:" " type:REVERSE
  ```

  ```bash
  # Setup above branches
  # Squash
  # Rebase (and resolve conflicts)
  # Send PR, review, merge
  ```

  </div>

</div>

---

# Ammending - the mini-rebase

- You can do `git commit --amend` with the changes you have staged (i.e. `git add <your files>`). Can also be reused just to reword your commit.
- You will need to force push if you you already pushed up the changes
- Fun fact: Github keeps your commits, even if you force push over them. Once a secret has been pushed, change it :)
- Use `git push --force` if you know that you are the only one on your branch; use `git push --force-with-lease` if someone else may be working alongside you
  - `--force` is a brutal "delete everything remote, and replace with what I have locally`
  - `--force-with-lease` will check that it won't delete continue if changes have happened on your branch (i.e. does `git fetch` and makes sure no one else modified your branch in the meantime as to not overwrite stuff by accident)

---

# Stacking PRs - when reviews move slow

You will still need to resolve a lot of conflicts...

Do not use this as a cruch to vibe-code. Also, try to use this only when features really do depend on eachother.

```mermaid
gitGraph:
  commit id:"A1"
  commit id:"A2"
  commit id:"A3"
  branch feature1
  commit id:"M1"
  commit id:"M2"
  commit id:"M3"
  branch feature2
  commit id:"B1"
  commit id:"B2"
  branch feature3
  commit id:"C1"
  commit id:"C2"
```

---
layout: cover
---

# Section 2: GitHub
## Working on a <span v-mark.underline.red>Project</span>

Note: GitLab as well, or any other git platform

---

# How to review PRs

---

# Workflows

---

# DCO / Commit signing

---

# Conventional Commits

---

# Cargo Build, Cargo Check ...

---

# PR Labeler

---

# Time is limited, and there is much more to learn...

Come ask be about these things, if you are interested:

- `git stash` - temporarily store some changes; useful when checking out a branch for a biref seccond
- `git submodule` - hell on earth, but useful to have a git-in-git thing
- `git worktree` - Have more than one branch checked out at the same time
- Google's `repo` - Orchestrate multiple repositories at the same time. Famously used by Android Open Source Project (AOSP)
