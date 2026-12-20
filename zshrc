# https://github.com/drduh/config/blob/main/zshrc
umask 077
autoload -U colors && colors
autoload -U compinit && compinit

bindkey "^[[1;5C" vi-forward-word
bindkey "^[[1;3C" forward-word
bindkey "^[[1;5D" vi-backward-word
bindkey "^[[1;3D" backward-word

export today="$(date +%F)"
export ts="$(date +%s)"
export PS1="%{$fg[red]%}%h %{$fg[yellow]%}%~ %{$reset_color%}% "
export SPROMPT="$fg[red]%R$reset_color did you mean $fg[green]%r?$reset_color "
export NETWORK="$(ip a | sed -n '/state UP/ s/.: //p' | sed 's/:.*//g')"
export ROOT="$(command -v sudo || command -v doas)"
export HISTFILE="${HOME}/.histfile"
export HISTSIZE=200
export SAVEHIST=${HISTSIZE}

#export http_proxy="127.0.0.1:8118"
#export https_proxy="127.0.0.1:8118"
#export http_proxy="http://127.0.0.1:8118"
#export https_proxy="http://127.0.0.1:8118"

LANG="en_US.UTF-8"
export LC_ADDRESS=${LANG}
export LC_ALL=${LANG}
export LC_COLLATE=${LANG}
export LC_CTYPE=${LANG}
export LC_IDENTIFICATION=${LANG}
export LC_MEASUREMENT=${LANG}
export LC_MESSAGES=${LANG}
export LC_MONETARY=${LANG}
export LC_NAME=${LANG}
export LC_PAPER=${LANG}
export LC_TELEPHONE=${LANG}
export LC_TIME=${LANG}
export LESS="-FRX"
export LESSCHARSET="utf-8"
export LESSHISTFILE=-
export LESSSECURE=1
export GOPATH="${HOME}/go"
export GOBIN="${HOME}/go/bin"
export PYTHONSTARTUP="${HOME}/.pythonrc"
#export TZ="UTC"

setopt alwaystoend
setopt autocd
setopt autopushd
setopt completeinword
setopt correct
setopt extendedglob
setopt extendedhistory
setopt histignorealldups
setopt histignorespace
setopt histreduceblanks
setopt listtypes
setopt nobeep
setopt nocaseglob
setopt noclobber
setopt nullglob

zstyle ":completion:*" auto-description "specify %d"
zstyle ":completion:*" cache-path "${HOME}/.zsh_cache"
zstyle ":completion:*" completer _expand _complete _correct _approximate
zstyle ":completion:*" file-sort modification reverse
zstyle ":completion:*" format "completing %d"
zstyle ":completion:*" group-name ""
zstyle ":completion:*" hosts off
zstyle ":completion:*" list-colors "=(#b) #([0-9]#)*=36=31"
zstyle ":completion:*" menu select=long-list select=0
zstyle ":completion:*" use-cache on
zstyle ":completion:*" verbose yes
zstyle ":completion:*:kill:*" command "ps -u ${USER} -o pid,%cpu,tty,cputime,cmd"

alias -g G="| grep -i"
alias -g H="| head"
alias -g L="| less"
alias -g S="| sort"
alias -g T="| tail"
alias -g U="| uniq"
alias -g V="| vim -"
alias -g XC="| xclip -i"
alias -g XP="| xclip -o"
alias l="ls -ltrhsa"
alias ls="ls -lha"
alias lo="libreoffice"
alias logs="journalctl --follow"
alias t="tail -f"
alias v="vim -p"
alias cp="cp -i"
alias mv="mv -i"
alias rebootfw="systemctl reboot --firmware-setup"
alias rm="rm -i"
alias vcat="cat -t"

alias n="false"
alias y="true"

alias audio="pgrep pulseaudio||pulseaudio &;pacmd list-sinks|egrep '\*|card:'"
alias audio_set="pacmd set-default-sink ${1}"
alias bim="vim"
alias bios="${ROOT} dmidecode -s bios-version"
alias blk="lsblk -e 7 -o name,fstype,size,fsused,label,partlabel,mountpoint,parttype"
alias boots="journalctl --list-boots"
alias card-status="gpg --card-status"
alias cr="firejail --dbus-user=none chromium --enable-unveil --incognito --no-referrers --no-pings --no-experiments --disable-translate --dns-prefetch-disable --disable-background-mode --no-first-run --no-default-browser-check --ssl-version-min=tls1.2"
alias d="du -hd1 ."
alias dif="diff"
alias dimages="docker images --format '{{.Repository}}-{{.Tag}}' | sort"
alias dmsg="${ROOT} dmesg -wHT"
alias et="exiftool"
alias feh="feh --auto-rotate --auto-zoom --draw-filename --recursive --scale-down --image-bg black --verbose"
alias ff="firefox --ProfileManager --no-remote"
#alias ff="/Applications/Firefox.app/Contents/MacOS/firefox --ProfileManager --no-remote"
alias fonts="fc-list : family | sort"
alias fre="free -h"
alias ftb="firejail --profile=firejailed-tor-browser ${HOME}/Browser/start-tor-browser"
alias gc="git clone"
alias gitadd="git add"
alias gitcommit="git commit"
alias gitdiff="git diff"
alias gitpull="git pull"
alias gitpush="git push"
alias gitreset="git reset --hard origin/main"
alias gitstatus="git status"
alias goinit="go mod init main && go mod tidy"
alias gorun="go run ."
alias gp="for r in */.git ; do ( cd \$r/.. && git pull ; ) ; done"
alias grep="grep --color --text"
alias grepv="grep --invert-match"
alias gut="git"
alias html="html2text | tr -d '^I' | sed '/^[[:space:]]*$/d'"
alias kiwix-serve="docker run -v ${HOME}/kiwix:/data -p 8080:8080 ghcr.io/kiwix/kiwix-serve '*.zim'"
alias mailo="virsh --connect qemu:///system start 'openbsd' && sleep 10 && ssh -Y virtual -t thunderbird && virsh --connect qemu:///system shutdown 'openbsd'"
alias mnt="${ROOT} mount -o uid=1000 ${1}"
alias off="${ROOT} shutdown -h now"
alias ollamaDocker="docker exec ollama ollama"
alias oath="oathtool --totp=sha1 --base32"
function oath_lowsec_a { oath "$(cat ${HOME}/secrets/a)" }
function oath_lowsec_b { oath "$(cat ${HOME}/secrets/b)" }
alias oath_a="ykman oath accounts code a"
alias oath_b="ykman oath accounts code b"
alias p="python3"
alias pkg-info="apt-cache show"
alias proc="ps axjf"
alias rebootfw="systemctl reboot --firmware-setup"
alias resize_view="xrandr --output Virtual1 --mode 1600x1200"
alias sb="mokutil --sb-state"
alias slow_startup="systemd-analyze blame"
alias start_ollama="docker run --network=host -d --gpus=all -v ollama:/root/.ollama -p 11434:11434 --name ollama ollama/ollama"
alias start_webui="docker run --network=host -d -p 3000:8080 --add-host=host.docker.internal:host-gateway -v open-webui:/app/backend/data --name open-webui --restart always ghcr.io/open-webui/open-webui:latest"
alias tb="thunderbird --ProfileManager --no-remote"
alias test_sound="aplay -d 0 /usr/share/sounds/alsa/Front_Center.wav"
alias update="sudo apt update && sudo apt -y upgrade"
alias utc="date -u '+%Y.%m.%dT%H:%M'"
alais uuid="uuidgen"
alias vm="virt-manager"
alias vnc_start="x0vncserver -passwordfile ~/.vnc/passwd -display :0"
alias vnc_tv="ssh -Y tv -t remmina -c /home/media/.local/share/remmina/group_vnc_quick-connect_127-0-0-1-5900.remmina"
alias wifi="${ROOT} wpa_cli status"
alias wifich="iwlist ${NETWORK} channel | sed -n '/Current/ s/.*://p'"
alias wifi_scan="nmcli -f all dev wifi || ${ROOT} iwlist ${NETWORK} scan | grep -A5 Cell"
alias x="startx"
alias yt="youtube-dl --restrict-filenames --no-overwrites --write-info-json --write-thumbnail --no-call-home --force-ipv4 --format 'best[height<=720]'"
alias yt_max="youtube-dl --restrict-filenames --no-overwrites --write-info-json --write-thumbnail --no-call-home --force-ipv4"

alias x230_read_bot="flashrom -c 'MX25L6406E/MX25L6408E' -p linux_spi:dev=/dev/spidev0.0,spispeed=512 -r bottom.rom.${today}"
alias x230_read_top="flashrom -c 'MX25L3206E/MX25L3208E' -p linux_spi:dev=/dev/spidev0.0,spispeed=512 -r top.rom.${today}"
alias x230_write_bot="flashrom -c 'MX25L6406E/MX25L6408E' -p linux_spi:dev=/dev/spidev0.0,spispeed=512 -w coreboot-bottom.rom"
alias x230_write_top="flashrom -c 'MX25L3206E/MX25L3208E' -p linux_spi:dev=/dev/spidev0.0,spispeed=512 -w coreboot-top.rom"

alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."

function days_until {
  echo $(( ($(date -d "${1}" +%s) - $(date +%s)) / 86400 )) }

function dedupe {
  time find "${@}" ! -empty -type f -exec md5sum {} + | \
    sort | uniq -w32 -dD }

function dedupe_fast {
  time find "${@}" ! -empty -type f -exec crc32 {} + | \
    sort | uniq -w8 -D }

function dns_cf {
  curl -H "Accept: application/dns-json" \
    "https://1.1.1.1/dns-query?name=${1}" }

function domain {  # truncate to top level domain
  awk -S -F "." '!/^\s*$/{print ( $(NF-1)"."$(NF) )}' "${1}" }

function gas {  # get CIDRs for AS number
  whois -h whois.radb.net '!g'${1} }

function getGoes {
  curl -s -o "geo.${1}.$(date -u '+%Y%m%dT%H:%M').jpg" \
    "https://cdn.star.nesdis.noaa.gov/GOES18/ABI/SECTOR/${1}/GEOCOLOR/latest.jpg" }

function gpg_restart {
  pkill "gpg|pinentry|ssh-agent"
  eval $(gpg-agent --daemon --enable-ssh-support) }

function grepAddr {
  grep -Eo \
    "([0-9]{1,3}\.){3}[0-9]{1,3}" "${@}" }

function grepUrl {
  grep -Eo \
    "(https?|ftp|file)://[-A-Za-z0-9\+&@#/%?=~_|!:,.;]*[-A-Za-z0-9\+&@#/%=~_|]" "${@}" }

function adbpkg {
  for p in $(adb shell pm list package|awk -S -F "package:" '{print $2}'); \
    do echo -n "$p: "
      adb shell dumpsys package $p | \
        grep -i versionname | \
          awk -S -F "=" '{print $2}'
  done > adb.pkg.${today} }

function audit_getcap {
  getcap -r ${1:=.} 2> /dev/null }

function audit_setuid {
  find ${1:=.} -type f -perm -04000 -ls 2> /dev/null }

function b {
  echo ${1:=100} | \
    sudo tee /sys/class/backlight/amdgpu_bl1/brightness }

function backup {
  cp -v "${1}" "${1}.${ts}" }

function bat {
  upower -i /org/freedesktop/UPower/devices/battery_BAT0 | \
    grep -E "state|to\ full|percentage" || apm }

function calc {
  awk -S -v OFMT='%.10g' "BEGIN { print $* }"
}

function calc_grow {
  printf "%s at %s for %s:\n" \
    "${1:-100}" "${2:-1.10}" "${3:-10}"
  awk -S -v p="${1:-100}" -v rate="${2:-1.10}" -v y="${3:-10}" \
    'BEGIN {for (i=0; i<=y; i++) {b = p * rate; p = b; print i ": " p }}' }

function calc_percent () {
  for i in {-9..9}; do
    p=$((${1} * i / 100))
    v=$((${1} + p))
    if [ "$i" -lt 0 ]; then
      printf "%s%%: %s\n" "${i}" "${v}"
    else
      printf "+%s%%: %s\n" "${i}" "${v}"
    fi
  done }

function cert {
  cn="${1:-${ts}}"
  expire="${2:-8}"
  openssl req -new \
    -newkey rsa:4096 -nodes \
    -subj "/CN=${cn}" \
    -x509 -sha512 -days "${expire}" \
    -keyout "s.${cn}.pem" -out "s.${cn}.crt"
  openssl x509 -in "s.${cn}.crt" -noout \
    -subject -issuer -dates -serial
  for ft in \-sha1 \-sha256 \-sha512 ; do \
    openssl x509 -in "s.${cn}.crt" -noout \
    -fingerprint ${ft} | tr -d ":" ; done }

function cidr {
  whois -h "whois.arin.net" -- \
  "n + $(curl -s https://icanhazip.com/)" | \
    grep "CIDR:" }

function colours {
  for i in {001..255} ; do \
    printf "\x1b[38;5;${i}m${i}\n" | \
    tr "\n" " " ; done | fold -w 255 }

function convertEpoch {
  date -r "${1}" '+%m/%d/%Y-%H:%M:%S' }

function convertSecs {
  ((h=${1}/3600)) ; ((m=(${1}%3600)/60)) ; ((s=${1}%60))
  printf "${1} seconds is %02d hours, %02d minutes and %02d seconds\n" \
    ${h} ${m} ${s} }

function dump_arp {
  ${ROOT} tcpdump -eni ${NETWORK} -w arp-${ts}.pcap \
    "ether proto 0x0806" }

function dump_icmp {
  ${ROOT} tcpdump -ni ${NETWORK} -w icmp-${ts}.pcap \
    "icmp" }

function dump_pflog {
  ${ROOT} tcpdump -ni pflog0 -w pflog-${ts}.pcap \
    "not icmp6 and not host ff02::16 and not host ff02::d" }

function dump_syn {
  ${ROOT} tcpdump -ni ${NETWORK} -w syn-${ts}.pcap \
    "tcp[13] & 2 != 0" }

function dump_udp {
  ${ROOT} tcpdump -ni ${NETWORK} -w udp-${ts}.pcap \
    "udp and not port 443" }

function dump_dns {
  tshark -i ${NETWORK} -Y "dns.flags.response == 1" -Tfields \
    -e frame.time_delta -e dns.qry.name -e dns.a -Eseparator=, }

function dump_http {
  tshark -i ${NETWORK} -Y "http.request or http.response" -Tfields \
    -e ip.dst -e http.request.full_uri -e http.request.method \
      -e http.response.code -e http.response.phrase -Eseparator=, }

function dump_ssl {
  tshark -i ${NETWORK} -Y "ssl.handshake.certificate" -Tfields \
    -e ip.src -e x509sat.uTF8String -e x509sat.printableString \
      -e x509sat.universalString -e x509sat.IA5String \
        -e x509sat.teletexString -Eseparator=, }

function e {
  printf "%s entropy bits in %s characters at %s length\n" \
    $(awk -S -v c="${1}" -v l="${2}" "BEGIN { print log(c^l)/log(2) }") \
      "${1}" "${2}" }

function encrypt {  # list preferred id last
  output="${HOME}/$(basename ${1}).${today}.enc"
  gpg --armor --encrypt \
    --output "${output}" \
    -r "0xFF00000000000000" \
    -r "yubikey@example" \
    "${1}" && echo "${1} -> ${output}" }

function f {
  find . -iname "*${1}*" }

function fail {
  tput setaf 1 ; printf "ERROR: %s\n" "${1}" ; tput sgr0 }

function fd {
  find . -iname "*${1}*" -type d }

function firefoxHistory {
  sqlite3 "${1:=places.sqlite}" ".mode line" \
    "select title, url, datetime(last_visit_date/1000000, 'unixepoch') \
    as visit from moz_places order by last_visit_date desc;" }

function length {
  awk -S -v len="${1:=80}" 'length($0) > len' }

function lock {
  date
  xhost &>/dev/null || return
  (sleep 1 ; slock) 2>/dev/null &
  sleep 1 ; systemctl suspend }

function log {
  jq -c -n --arg t "$(date +%s)" --arg e "${1}" --arg m "${2}" \
    '{"time": $t, "event": $e, "message": $m}' }

function md {
  mkdir -p "${1:-${today}}" && cd "${1:-${today}}" }

function mem {
  ps -eo rss,pid,euser,args:100 --sort "%mem" | grep -i "${@}" | \
    awk -S '{printf $1/1024 "MB"; $1=""; print }' }

function myip {
  curl -fs --max-time 5 'https://icanhazip.com' ||
  curl -fs --max-time 5 'https://am.i.mullvad.net/ip' ||
  dig @208.67.222.222 A myip.opendns.com +short +time=2 +tries=1 }

function pdf {
  mupdf -r 180 -C FDF6E3 "${1}" }

function percentDiff {
  awk -v x="$1" -v y="$2" 'BEGIN {
    printf "%.2f%% diff between %s and %s\n", (y - x) / x * 100, x, y}' }

function png2jpg {
  for png in $(find . -type f -name "*.png") ; do
    image="${png%.*}"
    convert "${image}.png" "${image}.jpg" ; done }

function pong {
  ping -D -c5 -i.1 "${1:-1.1.1.1}" }

function newlineToComma {
  sed -z 's/\n/,/g' ${1} }

function noComment {
  grep -ve "^#" "${1}" }

function nonlocal {
  egrep -ve "^#|^255.255.255.255|^127.|^0.|^::1|^ff..::|^fe80::" "${1}" | \
    egrep -e "[1,2]|::" }

function nxdomains {
  for x in $(${ROOT} grep NXDOMAIN /var/log/dnsmasq | \
    awk '{print $6}' | sort | uniq) ; do printf "0.0.0.0 $x\n" ; done }

function pass {
  LC_ALL=C tr -dc "A-Z2-9" < /dev/urandom | \
    tr -d "IOS5U7T" | \
    fold  -w  ${PASS_FOLD:-4} | \
    paste -sd ${PASS_DELIM:--} - | \
    head  -c  ${PASS_LENGTH:-29}
  echo }

function rand {
  for item in \
    '[:digit:]' '[:upper:]' \
    '[:xdigit:]' '[:alnum:]' '[:graph:]' ; do \
      LC_ALL=C tr -dc "${item}" < /dev/urandom | \
      fold -w 64 | head -n 3 | \
      sed "-es/./ /"{1..64..16} ; done }

function randMac {
  openssl rand -hex 6 | sed 's/^\(.\)./\12/; s/../&:/g; s/:$//' }

function resizeFirefox {
  xdotool windowsize \
    $(xdotool search --name firefox | tail -n1) 1366 768 }

function reveal {
  output=$(echo "${1}" | rev | cut -c16- | rev)
  gpg --decrypt --output ${output} "${1}" \
    && echo "${1} -> ${output}" }

function rs {
  rsync --verbose --archive --human-readable \
        --progress --stats --ipv4 --compress \
        --log-file=$(mktemp) "${@}" }

function secret {
  output="${HOME}/$(basename ${1}).${today}.enc"
  gpg --armor --symmetric \
      --output ${output} \
      "${1}" && echo "${1} -> ${output}" }

function selfie {
  local out="${1:-$HOME/Pictures/selfie_$(date +%Y%m%d_%H%M%S).jpg}"
  ffmpeg -hide_banner -loglevel error -y \
    -f video4linux2 -input_format h264 -video_size 2560x1440 -framerate 30 \
    -i /dev/video0 -ss 2 -frames:v 1 -q:v 2 -update 1 "$out" }

function sortAddr {
  sort -t . -k 1,1n -k 2,2n -k 3,3n -k 4,4n "${@}" }

function sortLength {
  awk -S '{print length, $0}' | sort -n | cut -d " " -f2- }

function srl {
  doas cu -r -s 115200 -l cuaU0 2>/dev/null || \
    sudo minicom -D /dev/ttyUSB0 2>/dev/null || \
      printf "serial console disconnected\n" }

function stringLower {
  printf "${1}" | tr '[:upper:]' '[:lower:]' | tr -d ':' }

function topHistory {
  history 1 | awk -S '{CMD[$2]++;count++;}END {
    for (a in CMD)print CMD[a] " " CMD[a]/count*100 "% " a;}' | \
      column -c3 -s " " -t | sort -nr | nl |  head -n25 }

function topSize {
  du -hd1 . | awk '{printf "%s %08.2f\t%s\n",
    index("KMG", substr($1, length($1))),
    substr($1, 0, length($1)-1), $0}' |
  sort -r | cut -f2,3 }

function username {  # "username 8" - generate 8 usernames
  for i in {1..${1}} ; do
  printf "%s%s\n" \
    "$(awk -S 'length > 2 && length < 12 {print(tolower($0))}' \
    /usr/share/dict/words | grep -v "'" | sort -R | head -n2 | \
    tr "\n" "_" | iconv -f utf-8 -t ascii//TRANSLIT)" \
    "$(tr -dc "[:digit:]" < /dev/urandom | fold -w 4 | head -1)"
  done }

function versionFirefox {
  curl -s "https://product-details.mozilla.org/1.0/firefox_versions.json" |
    jq -r '.LATEST_FIREFOX_VERSION' }

function versionThunderbird {
  curl -s "https://product-details.mozilla.org/1.0/thunderbird_versions.json" |
    jq -r '.LATEST_THUNDERBIRD_VERSION' }

function vpn {
  ssh -C -N -L 5555:127.0.0.1:8118 vpn }

function zshaddhistory {
  whence "${${(z)1}[1]}" >| /dev/null || return 1
  local line cmd
  line=${1%%$'\n'}
  cmd=${line%% *}
  [[ ${#line} -ge 5 \
    && ${cmd} != (apm|apt-cache|b|base64|bzip2|cal|calc|cat|cd|chmod|convert|cp|curl|cvs|date|df|dig|dimages|disklabel|dmesg|doas|download|du|e|egrep|enc|ent|et|exiftool|f|fdisk|feh|ffplay|file|firejail|gimp|git|gpg|grep|hdiutil|head|hostname|ifconfig|kill|less|libreoffice|lp|ls|mail|make|man|mem|mkdir|mnt|mount|mpv|mv|myip|nc|nvtop|openssl|patch|pdf|pdfinfo|pgrep|ping|pkg_info|pkill|proc|ps|pylint|rand|rand_pass|rm|rsync|sched|scp|screenfetch|scrot|set|sha256|secret|sort|srm|ssh|ssh-keygen|startx|stat|strip|sudo|sysctl|tar|tmux|top|umount|uname|unzip|upload|uptime|useradd|vlc|vi|vim|wc|wget|which|whoami|whois|wireshark|xclip|xxd|ykman|yt|./pwd.sh|./purse.sh)
  ]]
}

function zzz {
  /usr/sbin/zzz 2>/dev/null || \
    systemctl suspend }

function distanceKmToMi {
  printf "%s km is %s mi\n" "${1:-100}" \
    $(awk -S -v f="${1:-100}" \
      'BEGIN { printf "%.2f\n", f*0.6214 }') }

function distanceMiToKm {
  printf "%s mi is %s km\n" "${1:-100}" \
    $(awk -S -v f="${1:-100}" \
      'BEGIN { printf "%.2f\n", f*1.609344 }') }

function tempCtoF {
  printf "%sc is %sf\n" "${1:-100}" \
    $(awk -S -v c="${1:-100}" \
      'BEGIN { printf "%.2f\n", (c*9/5)+32 }') }

function tempFtoC {
  printf "%sf is %sc\n" "${1:-100}" \
    $(awk -S -v f="${1:-100}" \
      'BEGIN { printf "%.2f\n", (f-32)*5/9 }') }

function volumeFlozToMl {
  printf "%s fl oz is %s ml\n" "${1:-100}" \
    $(awk -S -v f="${1:-100}" \
      'BEGIN { printf "%.2f\n", f*28.413 }') }

function weightKgToLbg {
  printf "%s kg is %s lb\n" "${1:-100}" \
    $(awk -S -v f="${1:-100}" \
      'BEGIN { printf "%.2f\n", f*2.2046226218 }') }

function weightLbToKg {
  printf "%s lb is %s kg\n" "${1:-100}" \
    $(awk -S -v f="${1:-100}" \
      'BEGIN { printf "%.2f\n", f*0.45359237 }') }

function path {
  if [[ -d "${1}" ]] ; then
    if [[ -z "${PATH}" ]] ; then
      export PATH="${1}"
    else
      export PATH="${PATH}:${1}"
    fi
  fi
}

export PATH=""
path "/usr/local/sbin"
path "/usr/local/bin"
path "/usr/sbin"
path "/usr/bin"
path "/sbin"
path "/bin"
path "/usr/local/go/bin"
#path "${HOME}/.local/bin"
#path "${HOME}/.docker/bin/"
#path "/opt/homebrew/bin"
#path "/usr/games"
#path "/usr/X11R6/bin"

#export PASS_DELIM="-"
#export PASS_FOLD=6
#export PASS_LENGTH=34

#export PWDSH_CLIP="xclip"
#export PWDSH_CLIP_ARGS="-i -selection clipboard"
#export PWDSH_DEST="screen"
#export PWDSH_TIME=5
#export PWDSH_COMMENT="pwd.sh ${HOST} ${today}"
#export PWDSH_DAILY=1
#export PWDSH_COPY=1
#export PWDSH_ECHO="*"
#export PWDSH_LEN=20
#export PWDSH_SAFE="safe"
#export PWDSH_INDEX="pwd.index"
#export PWDSH_BACKUP="pwd.${HOST}.${today}.${ts}.tar"
#export PWDSH_CHARS="A-Z0-9!?"
#export PWDSH_PEPPER="${HOME}/pwd.pepper"

#export PURSE_CLIP=${PWDSH_CLIP}
#export PURSE_CLIP_ARGS=${PWDSH_CLIP_ARGS}
#export PURSE_DEST=${PWDSH_DEST}
#export PURSE_TIME=${PWDSH_TIME}
#export PURSE_COMMENT="purse ${HOST} ${today}"
#export PURSE_DAILY=${PWDSH_DAILY}
#export PURSE_COPY=${PWDSH_COPY}
#export PURSE_ECHO=${PWDSH_ECHO}
#export PURSE_LEN=${PWDSH_LEN}
#export PURSE_SAFE=${PWDSH_SAFE}
#export PURSE_INDEX="purse.index"
#export PURSE_BACKUP="purse.${HOST}.${today}.${ts}.tar"
#export PURSE_CHARS=${PWDSH_CHARS}
#export PURSE_ENCIX=1

#export HOMEBREW_CASK_OPTS=--require-sha
#export HOMEBREW_NO_ANALYTICS=1
#export HOMEBREW_NO_AUTO_UPDATE=1
#export HOMEBREW_NO_INSECURE_REDIRECT=1

#export VAULT_ADDR="http://127.0.0.1:8200"
#export VAULT_ADDR="https://vault.local:8200"

#export GNUPGHOME="${HOME}/.gnupg"
#export GPG_TTY="$(tty)"
#export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
#gpgconf --launch gpg-agent
#gpg-connect-agent updatestartuptty /bye >/dev/null

# https://github.com/drduh/gone
export gone_proto="http"
export gone_host="127.0.0.1"
export gone_port="8080"
export gone_auth="mySecret"
export gone_header="X-Auth"
export gone_server="${gone_proto}://${gone_host}:${gone_port}"
export gone_cmd="curl -s -H '${gone_header}: ${gone_auth}' ${gone_server}"

alias goneList="${gone_cmd}/list | jq"
alias goneStat="${gone_cmd}/heartbeat | jq"
alias goneStatic="${gone_cmd}/static | jq"
alias goneRandom="${gone_cmd}/random/"
alias goneRandomCoin="${gone_cmd}/random/coin"
alias goneRandomNumber="${gone_cmd}/random/number"

function gonePut {
  curl -s -F "file=@${1}" -F "downloads=${2:-3}" -F "duration=${3:-20m}" \
    -H "${gone_header}: ${gone_auth}" "${gone_server}/upload" | jq}

function goneGet {
  curl -s -H "${gone_header}: ${gone_auth}" \
    "${gone_server}/download/${1}" }

function goneMsg {
  curl -s -H "${gone_header}: ${gone_auth}" \
    -F "message=${1}" "${gone_server}/msg" }
