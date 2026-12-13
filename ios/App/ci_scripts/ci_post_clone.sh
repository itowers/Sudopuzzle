#!/bin/sh
# Xcode Cloud: gera a pasta web (www), instala dependências e sincroniza o Capacitor
# antes de compilar. Roda automaticamente após o clone do repositório.
set -e

cd "$CI_PRIMARY_REPOSITORY_PATH"

export HOMEBREW_NO_AUTO_UPDATE=1
brew install node

npm ci
npm run build
npx cap sync ios
