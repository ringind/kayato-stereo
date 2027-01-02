swiftc -O shots-art/screen.swift -o screen
defaults write com.apple.dock autohide -bool true; killall Dock || true
./screen mode
app="$PWD/build/release/KAYATO Blood.app/Contents/MacOS/kayato"; mkdir -p out
put() { sips -s format jpeg -s formatOptions 88 "out/$1.png" --out small.jpg >/dev/null; base64 -i small.jpg | tr -d '\n' | fold -w 60000 | awk -v n="$1" '{print "PART " n " " NR " " $0}'; echo; }
look() { # name, seconds, how many pictures, whole screen or the largest window
  name=$1; secs=$2; n=$3; how=$4; shift 4
  env KAYATO_KEEP="$RUNNER_TEMP/keep-$name" KAYATO_LANG=en KAYATO_ART="$PWD/shots-art" "$@" "$app" > "out/$name.log" 2>&1 & pid=$!
  sleep "$secs"
  for k in $(seq "$n"); do
    if [ "$how" = window ]; then id=$(./screen list $pid | grep "Covers" | head -1 | cut -d' ' -f1); [ -n "$id" ] || id=$(./screen list $pid | sort -k2 -n -r | head -1 | cut -d' ' -f1); screencapture -x -o -l "$id" "out/$name-$k.png"; else screencapture -x "out/$name-$k.png"; fi
    put "$name-$k"; sleep 2
  done
  ./screen list $pid; kill $pid; wait $pid 2>/dev/null; head -c 600 "out/$name.log"
}
look stack 14 1 screen KAYATO_SHOW=open KAYATO_DYE="Red With Black Splatter"
look crate 14 1 window KAYATO_MENU=shelf KAYATO_VIEW=0,1,0,0,24 KAYATO_AT=2
look crate-gold 12 1 window KAYATO_MENU=shelf KAYATO_VIEW=0,0,0,0,24 KAYATO_AT=10
look shelf 12 1 window KAYATO_MENU=shelf KAYATO_VIEW=0,2,0,0,24 KAYATO_AT=6
look ring 12 1 window KAYATO_MENU=shelf KAYATO_VIEW=1,2,0,0,24 KAYATO_AT=3
look flow 12 1 window KAYATO_MENU=shelf KAYATO_VIEW=2,3,0,0,24 KAYATO_AT=11
look flow-gold 12 1 window KAYATO_MENU=shelf KAYATO_VIEW=2,0,0,0,24 KAYATO_AT=8
look house 12 1 window KAYATO_MENU=shelf KAYATO_VIEW=1,1,0,0,24,1 KAYATO_AT=15
look whole-gold 8 4 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=2,4,1 KAYATO_DYE="Blue And White Marbled" KAYATO_ON=1
look whole-shop 8 4 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=1,4,2 KAYATO_DYE="Orange In Clear" KAYATO_ON=6
look whole-cover 8 3 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=0,5,5,1 KAYATO_DYE="Red With Black Splatter"
look whole-random 8 4 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=3,12,3 KAYATO_DYE="Translucent Red" KAYATO_ON=7
look v-splatter 8 1 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=0,5,0 KAYATO_DYE="Red With Black Splatter"
look v-marbled 8 1 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=0,5,0 KAYATO_DYE="Blue And White Marbled" KAYATO_ON=1
look v-core 8 1 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=0,5,0 KAYATO_DYE="Orange In Clear" KAYATO_ON=6
look v-picture 8 1 screen KAYATO_SHOW=open KAYATO_MENU=whole KAYATO_VIEW=0,5,0 KAYATO_DYE="Picture Disc" KAYATO_ON=8
exit 0
