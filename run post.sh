#!/usr/bin/env bash
# AI phone testers on Post (iPhone, sample mail). Usage: bash "run post.sh" [ios personas, default noah,yuki,clara]
# Post needs Xcode 27.1, which these free macos-15 machines don't have, so the testers download the simulator
# app that Post's own ios.yml publishes (gh workflow run ios.yml -R uvivatechnologies/post-mail-app -f testflight=false -f simulator=true).
set -euo pipefail
gh workflow run agent-testers.yml -R uvivatechnologies/post-slot-testers \
  -f app_id=com.yunoprojects.post \
  -f android_personas=none -f ios_personas="${1:-noah,yuki,clara}" \
  -f brief=briefs/post.md \
  -f ios_build="gh release download simulator -R uvivatechnologies/post-mail-app -p 'Post simulator.zip' -O post.zip --clobber && ditto -x -k post.zip ." \
  -f ios_app_path=Post.app
