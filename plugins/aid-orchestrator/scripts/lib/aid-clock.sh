#!/usr/bin/env bash
# aid-clock.sh — the time in milliseconds, the one way AID reads it.
#
# Never `date +%3N`: the date of newer Ubuntu releases (uutils coreutils) drops
# the leading zeros of a shortened fraction, so 1.005 s reads as 1.500 s and a
# measured duration comes out negative about one time in ten. `%N` (all nine
# digits) is right in every implementation, so the milliseconds are cut from it.
# test-static.bats refuses a shortened fraction anywhere in the plugin's scripts.

# aid_now_ms — milliseconds since the epoch
aid_now_ms() { local ns; ns="$(date +%s%N)"; echo "${ns%??????}"; }

# aid_now_iso_ms — the UTC time as YYYY-MM-DDTHH:MM:SS.mmmZ
aid_now_iso_ms() { local t; t="$(date -u +%Y-%m-%dT%H:%M:%S.%N)"; echo "${t%??????}Z"; }
