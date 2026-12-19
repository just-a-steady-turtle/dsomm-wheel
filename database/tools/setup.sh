#!/usr/bin/env bash

set -e

npm run -w database db:init
npm run -w database db:seed
npm run -w database db:bootstrap -- $1