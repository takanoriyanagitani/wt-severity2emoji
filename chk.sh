#!/bin/sh

sev2emoji(){
  local sev
  sev="${1:-0}"
  readonly sev

  node ./severity2emoji.mjs "${sev}"
}

sev2emoji 0
sev2emoji 1
sev2emoji 5
sev2emoji 9
sev2emoji 13
sev2emoji 17
sev2emoji 21
