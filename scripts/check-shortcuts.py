"""Integration checks using a temporary Git repository and a deterministic fzf.

Run on macOS/WSL: python3 scripts/check-shortcuts.py
"""

import os
from pathlib import Path
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[1]
SHORTCUTS = ROOT / "home/dot_config/zsh/shortcuts.zsh"


def run(argv, *, cwd, env, check=True):
    return subprocess.run(argv, cwd=cwd, env=env, text=True, capture_output=True, check=check)


with tempfile.TemporaryDirectory(prefix="dotfiles-shortcuts-") as directory:
    base = Path(directory)
    repo = base / "repo with spaces"
    repo.mkdir()
    bin_dir = base / "bin"
    bin_dir.mkdir()
    fzf = bin_dir / "fzf"
    fzf.write_text(
        '#!/usr/bin/env python3\n'
        'import os, sys\n'
        'rows = sys.stdin.read().splitlines()\n'
        'target = os.environ.get("TEST_PICK", "")\n'
        'for row in rows:\n'
        '    if row.split("\\t")[0] == target:\n'
        '        print(row)\n'
        '        break\n'
        'else:\n'
        '    sys.exit(130)\n',
        encoding="utf-8",
    )
    fzf.chmod(0o755)
    env = {**os.environ, "PATH": str(bin_dir) + os.pathsep + os.environ["PATH"]}
    env.update(GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL=os.devnull)
    env["HERDR_PANE_ID"] = "test-pane"

    def git(*args):
        return run(["git", *args], cwd=repo, env=env).stdout.strip()

    def shell(code, *, cwd=repo, pick="", check=True):
        return run(
            ["zsh", "-f", "-c", 'source "$1"; ' + code, "zsh", str(SHORTCUTS)],
            cwd=cwd, env={**env, "TEST_PICK": pick}, check=check,
        )

    git("init", "-b", "main")
    git("-c", "user.name=Test", "-c", "user.email=test@example.invalid",
        "commit", "--allow-empty", "-m", "initial")
    git("branch", "feature/test")
    shell("dotfiles-git-checkout", pick="refs/heads/feature/test")
    assert git("branch", "--show-current") == "feature/test"
    shell("dotfiles-git-checkout")  # fzf cancellation
    assert git("branch", "--show-current") == "feature/test"

    outside = shell("dotfiles-git-checkout", cwd=base, check=False)
    assert outside.returncode != 0 and "not inside" in outside.stderr

    empty = base / "empty"
    empty.mkdir()
    run(["git", "init", "-b", "main"], cwd=empty, env=env)
    assert "no branches yet" in shell("dotfiles-git-checkout", cwd=empty, check=False).stderr

    git("update-ref", "refs/remotes/origin/remote-feature", "HEAD")
    git("config", "remote.origin.url", str(base / "unused-remote"))
    git("config", "remote.origin.fetch", "+refs/heads/*:refs/remotes/origin/*")
    shell("dotfiles-git-checkout", pick="refs/remotes/origin/remote-feature")
    assert git("branch", "--show-current") == "remote-feature"
    assert git("config", "branch.remote-feature.merge") == "refs/heads/remote-feature"

    # A conflicting uncommitted file must block checkout rather than be discarded.
    (repo / "shared.txt").write_text("branch version\n")
    git("add", "shared.txt")
    git("-c", "user.name=Test", "-c", "user.email=test@example.invalid",
        "commit", "-m", "branch file")
    (repo / "shared.txt").write_text("uncommitted work\n")
    blocked = shell("dotfiles-git-checkout", pick="refs/heads/main", check=False)
    assert blocked.returncode != 0
    assert git("branch", "--show-current") == "remote-feature"
    assert (repo / "shared.txt").read_text() == "uncommitted work\n"

    # Stub only the interactive ZLE calls; the widget must change this shell's cwd.
    destination = base / "chosen directory"
    destination.mkdir()
    result = run(
        ["zsh", "-f", "-c",
         'source "$1"; function zle() { :; }; '
         'function zi() { builtin cd -- "$TEST_DEST"; }; _dotfiles_zi_widget; print -r -- "$PWD"',
         "zsh", str(SHORTCUTS)],
        cwd=repo, env={**env, "TEST_DEST": str(destination)},
    )
    assert result.stdout.strip() == str(destination)
    keys = shell("bindkey -M emacs $'\\e[17~'; bindkey -M emacs $'\\e[18~'")
    assert "dotfiles-zi" in keys.stdout and "dotfiles-branch" in keys.stdout
    outside_herdr = run(
        ["zsh", "-f", "-c", 'source "$1"; bindkey -M emacs $\'\\e[17~\'; bindkey -M emacs $\'\\e[18~\'',
         "zsh", str(SHORTCUTS)],
        cwd=repo, env={k: v for k, v in env.items() if k != "HERDR_PANE_ID"},
    )
    assert "dotfiles-zi" not in outside_herdr.stdout and "dotfiles-branch" not in outside_herdr.stdout
    print("PASS: local/remote checkout, cancellation, non-repository, unborn repository,")
    print("      uncommitted-work protection, directory widget and Herdr-only bindings")
