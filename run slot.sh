#!/usr/bin/env bash
# AI phone testers on Slot (iPhone, sample calendars). Usage: bash "run slot.sh" [ios personas, default noah,yuki,clara,daan]
# Slot needs Xcode 27.1, which these free macos-15 machines don't have, so the testers download the simulator
# app that Slot's own ios.yml publishes (run it with testflight=false, simulator=true). GitHub turns the spaces
# in "Slot simulator.zip" into dots, hence the pattern.
set -euo pipefail
gh api -X POST repos/uvivatechnologies/post-slot-testers/actions/workflows/agent-testers.yml/dispatches -f ref=main \
  -f 'inputs[app_id]=com.yunoprojects.slot' \
  -f 'inputs[android_personas]=none' -f "inputs[ios_personas]=${1:-noah,yuki,clara,daan}" \
  -f 'inputs[brief]=briefs/slot.md' \
  -f "inputs[ios_build]=gh release download simulator -R uvivatechnologies/slot-calendar-app -p 'Slot*simulator.zip' -O slot.zip --clobber && ditto -x -k slot.zip ." \
  -f 'inputs[ios_app_path]=Slot.app'
