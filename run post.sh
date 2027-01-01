#!/usr/bin/env bash
# AI phone testers on Post (iPhone, sample mail). Usage: bash "run post.sh" [ios personas, default noah,yuki,clara,daan]
# Post needs Xcode 27.1, which these free macos-15 machines don't have, so the testers download the simulator
# app that Post's own ios.yml publishes (run it with testflight=false, simulator=true). GitHub turns the spaces
# in "Post simulator.zip" into dots, hence the pattern.
set -euo pipefail
gh api -X POST repos/uvivatechnologies/post-slot-testers/actions/workflows/agent-testers.yml/dispatches -f ref=main \
  -f 'inputs[app_id]=com.yunoprojects.post' \
  -f 'inputs[android_personas]=none' -f "inputs[ios_personas]=${1:-noah,yuki,clara,daan}" \
  -f 'inputs[brief]=briefs/post.md' \
  -f "inputs[ios_build]=gh release download simulator -R uvivatechnologies/post-mail-app -p 'Post*simulator.zip' -O post.zip --clobber && ditto -x -k post.zip ." \
  -f 'inputs[ios_app_path]=Post.app'
