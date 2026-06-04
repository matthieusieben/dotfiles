export LANG=en_US.UTF-8
export EDITOR='vim'
export DEFAULT_USER='msi'

export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad

export NODE_COMPILE_CACHE=~/.cache/node-compile-cache

# https://twitter.com/JNYBGR/status/1754838614402310645
# npm set fund false
# npm set audit false
export DISABLE_OPENCOLLECTIVE=1
export ADBLOCK=1

export ANDROID_HOME=$HOME/Library/Android/sdk

export DB_TEST_POSTGRES_URL="postgresql://msi:@localhost:5432/bluesky-test"
export DB_POSTGRES_URL="postgresql://msi:@localhost:5432/bluesky"
export REDIS_TEST_HOST="127.0.0.1:6379"
export REDIS_HOST="127.0.0.1:6379"

# Resolves issues with Ansible forking
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
