#!/usr/bin/env bash
# Smoke test for the R8-minified release build on an Android 16 emulator:
# installs, launches, checks the process survives, and calls the embedded server
# (Ktor + kotlinx.serialization are the usual R8 casualties).
set -uo pipefail
PKG=com.kirimly.app
mkdir -p smoke
fail() {
  echo "::error title=Smoke test failed::$1"
  adb logcat -d > smoke/logcat.txt 2>/dev/null || true
  adb exec-out screencap -p > smoke/failure.png 2>/dev/null || true
  grep -A40 "FATAL EXCEPTION" smoke/logcat.txt | head -n 120 || true
  exit 1
}
crashed() { adb logcat -d -b crash 2>/dev/null | grep -q "$PKG"; }

APK=$(ls apk/*.apk | head -n 1)
[ -n "$APK" ] || fail "release APK not found"
adb install -r -g "$APK" || fail "install failed"
adb logcat -c || true

adb shell am start -W -n "$PKG/.MainActivity" || fail "launch failed"
sleep 25
adb exec-out screencap -p > smoke/1-launch.png || true
adb shell pidof "$PKG" > /dev/null || fail "app process is not running after launch"
crashed && fail "app crashed after launch"

# The server listens on the first free port from 8080.
PORT=""
for p in $(seq 8080 8089); do
  adb forward tcp:$((10000 + p)) tcp:$p > /dev/null 2>&1
  if curl -fsS -m 5 "http://127.0.0.1:$((10000 + p))/api/info" -o smoke/info.json 2>/dev/null; then
    PORT=$p
    break
  fi
done
[ -n "$PORT" ] || fail "embedded server did not answer /api/info on 8080-8089"
echo "Server on port $PORT: $(cat smoke/info.json)"
grep -q '"deviceName"' smoke/info.json || fail "/api/info is not the expected JSON"

BASE="http://127.0.0.1:$((10000 + PORT))"
curl -fsS -m 5 "$BASE/" -o smoke/portal.html || fail "portal page failed"
grep -q "Kirimly" smoke/portal.html || fail "portal page has no Kirimly content"
curl -fsS -m 5 "$BASE/assets/host-grotesk.woff2" -o /dev/null || fail "portal font failed"
# JSON body in, JSON out (serialization round trip); wrong code is fine, a 500 is not.
code=$(curl -sS -m 5 -o smoke/verify.json -w '%{http_code}' -H 'Content-Type: application/json' \
  -d '{"pin":"0000"}' "$BASE/api/verify-pin")
case "$code" in 2*|4*) ;; *) fail "/api/verify-pin returned HTTP $code" ;; esac
code=$(curl -sS -m 5 -o smoke/shared.json -w '%{http_code}' "$BASE/api/shared-files")
case "$code" in 2*|4*) ;; *) fail "/api/shared-files returned HTTP $code" ;; esac

# Move around the app: send to background, bring back, rotate.
adb shell input keyevent KEYCODE_HOME; sleep 3
adb shell am start -n "$PKG/.MainActivity" > /dev/null; sleep 5
adb shell settings put system accelerometer_rotation 0
adb shell settings put system user_rotation 1; sleep 4
adb exec-out screencap -p > smoke/2-landscape.png || true
adb shell settings put system user_rotation 0; sleep 3
adb exec-out screencap -p > smoke/3-portrait.png || true

adb shell pidof "$PKG" > /dev/null || fail "app process died during the test"
crashed && fail "app crashed during the test"
adb logcat -d > smoke/logcat.txt 2>/dev/null || true
echo "Smoke test passed (server port $PORT)."
