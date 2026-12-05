#!/bin/bash
set -a
source "$HOME/rsi30-screener/.env"
set +a

LOGDIR="$HOME/rsi30-screener/logs"
last_mod() { [ -f "$1" ] && date -r "$1" "+%m-%d %H:%M" || echo "없음"; }

UPTIME=$(uptime -p)
MEM=$(free -m | awk '/Mem:/ {printf "%d/%dMB", $3, $2}')
SWAP=$(free -m | awk '/Swap:/ {printf "%d/%dMB", $3, $2}')
DISK=$(df -h / | awk 'NR==2 {print $5}')

MSG="💚 서버 정상 작동 중
⏱ $UPTIME
🧠 메모리 $MEM · 스왑 $SWAP
📀 디스크 $DISK 사용

최근 로그 갱신 (UTC)
- 미국 EOD: $(last_mod "$LOGDIR/eod.log")
- 국장: $(last_mod "$LOGDIR/kr_eod.log")
- 프리마켓: $(last_mod "$LOGDIR/premarket.log")
- 한국장 오픈: $(last_mod "$LOGDIR/kr_open.log")"

curl -s -X POST "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
  -d chat_id="${TELEGRAM_CHAT_ID}" \
  --data-urlencode text="$MSG" > /dev/null
