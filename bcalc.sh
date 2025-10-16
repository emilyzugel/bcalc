#!/bin/bash

show_calculator() {
  clear
  echo
  echo "   ╔══════════════════════════╗"
  echo "   ║        CALCULATOR        ║"
  echo "   ╠══════════════════════════╣"
  echo "   ║ ┌──────────────────────┐ ║"
  printf "  %25s \n" "$1"
  echo "   ║ └──────────────────────┘ ║"
  echo "   ║                          ║"
  echo "   ║   7   8   9   (     C    ║"
  echo "   ║   4   5   6   *     ←    ║"
  echo "   ║   1   2   3   /     -    ║"
  echo "   ║   0   .       +     =    ║"
  echo "   ║                          ║"
  echo "   ╚══════════════════════════╝"
  echo
  echo -n "    ➜ "
}

calculate() {
  local expr="$1"

  # Use Python for calculation
  python3 -c "
try:
    result = $expr
    if result == int(result):
        print(int(result))
    else:
        print(result)
except:
    print('ERROR')
" 2>/dev/null
}

main() {
  local display="0"

  while true; do
    show_calculator "$display"
    read input

    case "$input" in
    quit | exit | q)
      echo "    Goodbye!"
      break
      ;;
    "")
      continue
      ;;
    clear | C)
      display="0"
      ;;
    *)
      # Use Python to calculate
      result=$(calculate "$input")
      if [[ "$result" == "ERROR" ]]; then
        display="ERROR"
      else
        display="$result"
      fi
      ;;
    esac
  done
}

main
