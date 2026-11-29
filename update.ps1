# Moves every library that tracks a branch to the newest commit on that branch.
# The forks have no branch in .gitmodules, so they stay on the commit pinned here.
# Review with "git diff --submodule=log", build, then commit.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$tracked = git config -f .gitmodules --name-only --get-regexp '\.branch$' |
    ForEach-Object { $_ -replace '^submodule\.(.*)\.branch$', '$1' }

git submodule sync --quiet
git submodule update --init
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
git submodule update --remote -- $tracked
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
git diff --submodule=log
