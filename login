#!/usr/bin/env bash
#
# Login to the unifi device and save a valid cookie and headers file
#
# Author: Dave Eddy <dave@daveeddy.com>
# Date: September 03, 2025
# License: MIT

. ./conf || exit 1

# stop here if we are already logged in (just assume it's valid)
if [[ -f $COOKIES || -f $HEADERS ]]; then
	echo "$COOKIES or $HEADERS already exist - remove them to force a new login" >&2
	exit 1
fi

# construct the login endpoint body
body=$(jq -n \
    --arg user "$USER" \
    --arg pass "$PASS" \
    '{"username":$user,"password":$pass}'
)

echo "logging in to $HOST as $USER"

# send the request
curl -sk -c "$COOKIES" -D "$HEADERS" \
    -H 'Content-Type: application/json' \
    -d "$body" \
    "$HOST/api/auth/login" > /dev/null

if (($? != 0)); then
	echo 'login failed' >&2
	exit 1
fi

echo "done: data written to $COOKIES and $HEADERS"
