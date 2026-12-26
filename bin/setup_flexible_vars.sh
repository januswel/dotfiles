#!/bin/sh

# shellcheck disable=SC2139
# shellcheck disable=SC1090

# settings for macOS
if [ "Darwin" = "$(uname)" ]; then
  export LANGUAGE=C

  # HomeBrew
  eval "$(/opt/homebrew/bin/brew shellenv)"

  # coreutils
  COREUTILS_PATH=$(brew --prefix coreutils)
  export PATH="${COREUTILS_PATH}/libexec/gnubin":"${PATH}"

  # terminal settings
  EDITOR=$(brew --prefix)/bin/vim
  export EDITOR
  export LESS="-gj5"

  # mise
  eval "$(mise activate zsh)"

  # Git
  GIT_PATH=$(brew --prefix git)
  export PATH="${GIT_PATH}/bin":"${PATH}"

  # Java for React Native Android
  JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
  export JAVA_HOME
  export PATH="${JAVA_HOME}/bin":"${PATH}"
  alias java="java -Dfile.encoding=UTF-8"
  alias javac="javac -J-Dfile.encoding=UTF-8"

  # Android development
  export ANDROID_HOME="${HOME}/Library/Android/sdk"
  ANDROID_EMULATOR=${ANDROID_HOME}/emulator
  ANDROID_TOOLS=${ANDROID_HOME}/tools
  ANDROID_BIN=${ANDROID_HOME}/tools/bin
  ANDROID_PLATFORM_TOOLS=${ANDROID_HOME}/platform-tools
  export PATH="${ANDROID_EMULATOR}":"${ANDROID_TOOLS}":"${ANDROID_BIN}":"${ANDROID_PLATFORM_TOOLS}":"${PATH}"

  # VSCode
  VSCODE_BIN=/Applications/Visual\ Studio\ Code.app/Contents/Resources/app/bin/
  export PATH="${VSCODE_BIN}:${PATH}"

  # Google Cloud
  GCP_SDK_PATH_FILE=~/lib/google-cloud-sdk/path.zsh.inc
  if [ -f ${GCP_SDK_PATH_FILE} ]; then
    . ${GCP_SDK_PATH_FILE}
  fi
  GCP_SDK_COMPLETE_FILE=~/lib/google-cloud-sdk/completion.zsh.inc
  if [ -f ${GCP_SDK_COMPLETE_FILE} ]; then
    . ${GCP_SDK_COMPLETE_FILE}
  fi

  # PostgreSQL
  PG_HOME=$(brew --prefix libpq)
  export PATH="${PG_HOME}/bin:$PATH"
  export PG_LIB_DIR="${PG_HOME}/lib"
  export PKG_CONFIG_PATH="${PG_HOME}/lib/pkgconfig:${PKG_CONFIG_PATH}"

  # Claude Code
  export PATH="${HOME}/.local/bin:${PATH}"
  # with `/model opusplan`
  export ANTHROPIC_DEFAULT_OPUS_MODEL='claude-fable-5-1'
  export ANTHROPIC_DEFAULT_SONNET_MODEL='claude-opus-5-5'
  export CLAUDE_CODE_THRIFTY_SONIC=1

  # npm
  export NPM_CONFIG_USERCONFIG="$HOME/.config/npm/npmrc"

  # my utilities
  export PATH=~/bin:"${PATH}"
fi

if [ -x nvim ]; then
  alias vim=nvim
fi

alias ls="ls --color=auto"
alias cp="cp -i"
alias mv="mv -i"
alias rm="rm -i"
