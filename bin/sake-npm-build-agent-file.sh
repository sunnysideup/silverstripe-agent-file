#!/bin/bash

source ~/.nvm/nvm.sh
nvm use node

echo '------------------------------'
echo ' run build'
echo '------------------------------'
vendor/bin/webpack install vendor/sunnysideup/agent-file/client
vendor/bin/webpack build vendor/sunnysideup/agent-file/client --no-jquery
echo '------------------------------'
