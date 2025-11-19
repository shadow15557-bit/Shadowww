#!/bin/bash
# SHADOW TOOL v6 - Termux Script
PROFILE_FILE="profile.db"
PASSWORD="shadow1"

ensure_profile() {
  if [ ! -f "$PROFILE_FILE" ]; then
    cat > "$PROFILE_FILE" <<EOF
id=shadow_id
email=shadow@tool.com
pass=1234
money=0
cars_unlocked=none
houses_unlocked=none
damage_off=false
engine_v16=false
auto_win=false
friends=5
coins=0
smoke_unlocked=false
fuel_unlimited=false
EOF
  fi
}

get_val() { grep -E "^${1}=" "$PROFILE_FILE" | cut -d'=' -f2-; }
set_val() {
  if grep -q -E "^${1}=" "$PROFILE_FILE"; then
    sed -i "s#^${1}=.*#${1}=${2}#" "$PROFILE_FILE"
  else echo "${1}=${2}" >> "$PROFILE_FILE"; fi
}

add_money_50m() {
  local cur=$(get_val money); cur=${cur:-0}
  cur=$((cur+50000000))
  set_val money "$cur"
  echo "Added 50M money."
}

add_30k_coins() {
  local c=$(get_val coins); c=${c:-0}
  c=$((c+30000))
  set_val coins "$c"
  echo "Added 30,000 coins."
}

unlock_smoke() {
  set_val smoke_unlocked true
  echo "Smoke unlocked."
}

unlock_unlimited_fuel() {
  set_val fuel_unlimited true
  echo "Unlimited fuel activated."
}

delete_account() {
  rm -f "$PROFILE_FILE"
  touch "$PROFILE_FILE"
  echo "Account data deleted."
}

change_id() {
  read -p "Enter new ID: " x
  set_val id "$x"
  echo "ID changed."
}

change_email_pass() {
  read -p "Enter new email: " e
  read -p "Enter new pass: " p
  set_val email "$e"
  set_val pass "$p"
  echo "Email & pass updated."
}

delete_friends() {
  set_val friends 0
  echo "Friends deleted."
}

unlock_chrome_cars() { set_val cars_unlocked chrome_all; echo "Chrome cars unlocked."; }
unlock_all_houses() { set_val houses_unlocked all; echo "All houses unlocked."; }
disable_car_damage() { set_val damage_off true; echo "Damage disabled."; }
unlock_engine_v16() { set_val engine_v16 true; echo "V16 engine unlocked."; }
activate_auto_win() { set_val auto_win true; echo "Auto-win activated."; }

show_profile() {
  echo "===== PROFILE ====="
  cat "$PROFILE_FILE"
  echo "==================="
  read -p "Press Enter..."
}

read -p "Enter tool password: " input
[ "$input" != "$PASSWORD" ] && echo "Wrong password" && exit

ensure_profile

while true; do
  clear
  cat <<EOF
=========== SHADOW TOOL v6 ===========
1) Show Profile
2) Add Money (50M)
3) Add 30k Coins
4) Change ID
5) Change Email & Password
6) Delete Friends
7) Unlock Chrome Cars
8) Unlock All Houses
9) Disable Car Damage
10) Unlock Engine V16
11) Auto-Win Races
12) Unlock Smoke
13) Unlock Unlimited Fuel
14) Delete Account
0) Exit
======================================
EOF

  read -p "Choose option: " o
  case $o in
    1) show_profile ;;
    2) add_money_50m; read -p "Press Enter..." ;;
    3) add_30k_coins; read -p "Press Enter..." ;;
    4) change_id; read -p "Press Enter..." ;;
    5) change_email_pass; read -p "Press Enter..." ;;
    6) delete_friends; read -p "Press Enter..." ;;
    7) unlock_chrome_cars; read -p "Press Enter..." ;;
    8) unlock_all_houses; read -p "Press Enter..." ;;
    9) disable_car_damage; read -p "Press Enter..." ;;
    10) unlock_engine_v16; read -p "Press Enter..." ;;
    11) activate_auto_win; read -p "Press Enter..." ;;
    12) unlock_smoke; read -p "Press Enter..." ;;
    13) unlock_unlimited_fuel; read -p "Press Enter..." ;;
    14) delete_account; read -p "Press Enter..." ;;
    0) exit ;;
    *) echo "Invalid"; sleep 1 ;;
  esac
done
