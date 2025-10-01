# Working with Submodules

This repository uses git submodules to manage the `api/` and `web/` directories. Here's everything you need to know.

## 📖 What are Submodules?

Submodules allow you to keep separate git repositories as subdirectories within a parent repository. Each submodule:
- Has its own commit history
- Can be developed independently
- Points to a specific commit in its remote repository

## 🚀 Initial Setup

### Clone with Submodules (Recommended)
```bash
git clone --recursive git@github.com:j-d0g/chess_gpt_arena.git
```

### Already Cloned? Initialize Submodules
```bash
git submodule update --init --recursive
```

## 🔄 Daily Workflow

### Update Submodules to Latest
```bash
# Update all submodules to their latest commits
git submodule update --remote

# Update specific submodule
git submodule update --remote api
```

### Make Changes in a Submodule

1. **Navigate into the submodule**:
```bash
cd api  # or web
```

2. **Create a branch** (recommended):
```bash
git checkout -b feature/my-new-feature
```

3. **Make your changes**, then commit:
```bash
git add .
git commit -m "Add new feature"
```

4. **Push to the submodule's remote**:
```bash
git push origin feature/my-new-feature
# or if pushing to main:
git push origin main
```

5. **Update parent repository** to reference new commit:
```bash
cd ..  # back to parent repo
git add api
git commit -m "Update api submodule to include new feature"
git push
```

## 🎯 Common Tasks

### Check Submodule Status
```bash
# From parent repo
git submodule status

# Shows:
# +0d5da22 api (heads/main)
# +af5f1bf web (heads/main)
```

### Pull Changes from Parent Repo
When someone else updates the submodule references:
```bash
git pull
git submodule update --init --recursive
```

### Switch Submodule Branch
```bash
cd api
git checkout develop  # or any branch
cd ..
```

### Reset Submodule to Parent's Referenced Commit
If your submodule is in a weird state:
```bash
git submodule update --init --recursive --force
```

## ⚠️ Important Notes

### Detached HEAD State
Submodules often checkout specific commits, putting them in "detached HEAD" state. This is normal! Just create a branch if you want to make changes:
```bash
cd api
git checkout -b my-branch
```

### Always Commit Submodule Changes First
The workflow is always:
1. Commit/push changes **inside** the submodule
2. Then commit/push the submodule reference update in the **parent** repo

### Parent Repo Only Stores References
The parent repo doesn't store any submodule code, just:
- The repository URL (in `.gitmodules`)
- The specific commit hash to checkout

## 🔧 Troubleshooting

### "Submodules not initialized" error
```bash
git submodule update --init --recursive
```

### Submodule shows modifications but you didn't change anything
```bash
cd api
git status  # check what changed
git checkout .  # discard changes
```

### Reset everything
```bash
git submodule deinit -f .
git submodule update --init --recursive
```

### Remove a submodule
```bash
git submodule deinit api
git rm api
rm -rf .git/modules/api
```

## 📚 Resources

- [Git Submodules Documentation](https://git-scm.com/book/en/v2/Git-Tools-Submodules)
- [Atlassian Submodules Tutorial](https://www.atlassian.com/git/tutorials/git-submodule)

---

**Questions?** Check the parent repo's README.md or individual submodule documentation.

