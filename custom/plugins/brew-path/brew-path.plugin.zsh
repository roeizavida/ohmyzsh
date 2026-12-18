###############################################
# Homebrew Path
# Must load right after brew and before pyenv so pyenv/proto shims stay ahead of Homebrew binaries
###############################################
PATH="${HOMEBREW_PREFIX}/bin:/usr/local/sbin:$PATH"
