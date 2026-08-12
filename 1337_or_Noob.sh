#!/usr/bin/env bash
# 1337_or_Noob.sh — The most scientifically inaccurate OS purity test on Earth.
# Usage: ./1337_or_Noob.sh [--hardmode] <os_name>
# Example: ./1337_or_Noob.sh --hardmode blackarch

set -uo pipefail

SCRIPT_NAME="$(basename "$0")"
VERSION="v3.0 — EPIC 1337355 CRINGE EDITION"
HARDMODE=false
OS_INPUT=""

# ── Colors ────────────────────────────────────────────────────────────────────
endColour="\033[0m"
greenColour="\033[1;32m"
redColour="\033[1;31m"
blueColour="\033[1;34m"
yellowColour="\033[1;33m"
purpleColour="\033[1;35m"
cyanColour="\033[1;36m"
lightblueColour="\033[38;5;39m"
lightcyanColour="\033[38;5;51m"
orangeColour="\033[38;5;208m"
hotpinkColour="\033[38;5;199m"
limeColour="\033[38;5;118m"
goldColour="\033[38;5;220m"
violetColour="\033[38;5;129m"
coralColour="\033[38;5;203m"
springColour="\033[38;5;46m"
magentaColour="\033[38;5;201m"
darkgrayColour="\033[38;5;240m"
whiteColour="\033[38;5;231m"

# ── Cringe RNG ────────────────────────────────────────────────────────────────
LEET_SCORE=50
RANK="Script Kiddie In Denial"
ACHIEVEMENTS=()
HARDMODE_CLEARED=false

roll_d20() { echo $((RANDOM % 20 + 1)); }
roll_d100() { echo $((RANDOM % 100 + 1)); }

dramatic_pause() {
    local msg="${1:-Analyzing your life choices}"
    local dots=4
    [[ "$HARDMODE" == true ]] && dots=6
    echo -ne "${darkgrayColour}${msg}"
    for _ in $(seq 1 "$dots"); do
        echo -ne "."
        sleep "$([[ "$HARDMODE" == true ]] && echo 0.5 || echo 0.35)"
    done
    echo -e "${endColour}"
}

type_cringe() {
    local text="$1"
    local color="${2:-$whiteColour}"
    local delay="${3:-0.02}"
    [[ "$HARDMODE" == true ]] && delay="0.012"
    echo -ne "${color}"
    local i ch
    for ((i = 0; i < ${#text}; i++)); do
        ch="${text:i:1}"
        echo -n "$ch"
        sleep "$delay"
    done
    echo -e "${endColour}"
}

add_achievement() { ACHIEVEMENTS+=("$1"); }

adjust_score() {
    local delta=$1
    [[ "$HARDMODE" == true ]] && (( delta > 0 )) && delta=$((delta + delta / 4))
    [[ "$HARDMODE" == true ]] && (( delta < 0 )) && delta=$((delta + delta / 5))
    LEET_SCORE=$((LEET_SCORE + delta))
    (( LEET_SCORE > 9999 )) && LEET_SCORE=9999
    (( LEET_SCORE < -9000 )) && LEET_SCORE=-9000
}

random_roast() {
    local -a roasts=(
        "Your /etc/passwd is mostly vibes and regret."
        "Even your PATH is lost."
        "You compile excuses faster than code."
        "Your threat model is 'hope the WiFi password is long.'"
        "You think 'sudo bang bang' is a personality trait."
        "Your OPSEC is posting screenshots with notifications visible."
        "You learned hacking from a TikTok with a robot voice."
        "Your homelab is three Docker containers and a prayer."
        "You call nmap a 'deep scan' when you run fast mode."
        "Your keyboard has more RGB than your understanding of SELinux."
        "You think reverse engineering is a college major."
        "The idea of creating your prompts horrifies you more than the idea of being hacked."
        "You would sell your grandma for a good prompt engineering bundle."
        "You buy Arch merch but you can't find a way to install it."
        "Your debugging methodology concists of sudo rm -rf /* and start over."
        "Your so broke you look at wifimap every time you connect to a network."
        "Your so lost you can't even figure out apple maps."
        "You see yourself as an Elon Musk type personality but you can't even code your own landing page."
        "Your subscribed to audible but you can't even read a book."
        "To you diving intorabbit holes on TikTok offer wisdom beyond your years."
    )
    local -a hard_roasts=(
        "Your dotfiles repo has more stars than your employability."
        "You pronounce Linux 'Linix' in job interviews."
        "Your resume says 'ethical hacker' but your browser history says 'creepy guy.'"
        "You have a HackTheBox account and zero logged hours. We checked spiritually."
        "Your password policy is 'same as username but with a 1 at the end.'"
        "You think OPSEC means using incognito mode at Starbucks."
        "Your .bash_history is a war crime tribunal exhibit."
        "You brag about Arch but run Timeshift snapshots like Windows restore points."
        "Your threat model includes 'my cousin who works in IT.'"
        "You call yourself red team but your biggest exploit was guessing admin/admin."
        "You think 'sudo bang bang' is a personality trait."
        "You feel you have mastered SQL injection but you can't find your own API key."
        "When you first heard of blind injection you thought it was a cure for blindness."
        "Your grandmother is a better prompt engineer than you are."
        "Your idea of project loops is to keep repeating the same prompt until it works."
        "You would sell your grandmother for a bundle of sticks of RAM."
        "You would sell your grandma for one more stick of RAM."
        "Saying sha bang bang gets you banned from most chat rooms."
        "You say you understand SQL but have never installed a database."
        "You believed Mark Zuckerberg when he said he had your best interests at heart."
        "You consider Boris Cherny a visionary when he says loops is the future of programming."
        "You see yourself as an Elon Musk type personality but you can't even code your own landing page."
        "You consider yourself an AI expert because you can create meme slop from a prompt."

    )
    if [[ "$HARDMODE" == true ]]; then
        local pick=$((RANDOM % (${#roasts[@]} + ${#hard_roasts[@]})))
        if (( pick < ${#hard_roasts[@]} )); then
            echo "${hard_roasts[$pick]}"
        else
            echo "${roasts[$((pick - ${#hard_roasts[@]}))]}"
        fi
    else
        echo "${roasts[RANDOM % ${#roasts[@]}]}"
    fi
}

print_banner() {
    clear 2>/dev/null || true
    echo -e "${redColour}"
    cat <<'EOF'

                                           :                                    :           :
                                          t#,               L.                 t#,         t#,
       L         L                       ;##W.   j.         EW:        ,ft    ;##W.       ;##W.   .
       #K:       #K:    :;;;;;;;;;;;;;. :#L:WE   EW,        E##;       t#E   :#L:WE      :#L:WE   Ef.
   jt  :K#t      :K#t    jWWWWWWWW###L .KG  ,#D  E##j       E###t      t#E  .KG  ,#D    .KG  ,#D  E#Wi
  G#t    L#G.      L#G.          ,W#f  EE    ;#f E###D.     E#fE#f     t#E  EE    ;#f   EE    ;#f E#K#D:
  E#t     t#W,      t#W,        ,##f  f#.     t#iE#jG#W;    E#t D#G    t#E f#.     t#i f#.     t#iE#t,E#f.
  E#t  .jffD##f  .jffD##f      i##j   :#G     GK E#t t##f   E#t  f#E.  t#E :#G     GK  :#G     GK E#WEE##Wt
  E#t .fLLLD##L .fLLLD##L     i##t     ;#L   LW. E#t  :K#E: E#t   t#K: t#E  ;#L   LW.   ;#L   LW. E##Ei;;;;.
  E#t     ;W#i      ;W#i     t##t       t#f f#:  E#KDDDD###iE#t    ;#W,t#E   t#f f#:     t#f f#:  E#DWWt
  E#t    j#E.      j#E.     t##i         f#D#;   E#f,t#Wi,,,E#t     :K#D#E    f#D#;       f#D#;   E#t f#K;
  E#t  .D#f      .D#f      j##;           G#t    E#t  ;#W:  E#t      .E##E     G#t         G#t    E#Dfff##E,
  tf,  KW,       KW,      :##,             t     DWi   ,KK: ..         G#E      t           t     jLLLLLLLLL;
       G.        G.       ,W,                                           fE
                          ::                                             ,
EOF
    echo -e "${endColour}"
    if [[ "$HARDMODE" == true ]]; then
        echo -e "${hotpinkColour}        ╔══════════════════════════════════════════╗${endColour}"
        echo -e "${hotpinkColour}        ║   ⚡ HARDMODE — NO MERCY. NO DIGNITY. ⚡ ║${endColour}"
        echo -e "${hotpinkColour}        ║     EPIC 1337355 CRINGE EDITION v3.0     ║${endColour}"
        echo -e "${hotpinkColour}        ╚══════════════════════════════════════════╝${endColour}"
    else
        echo -e "${goldColour}        ╔══════════════════════════════════════════╗${endColour}"
        echo -e "${goldColour}        ║  OFFICIAL UNLICENSED 1337 CERTIFICATION  ║${endColour}"
        echo -e "${goldColour}        ║    ${VERSION}    ║${endColour}"
        echo -e "${goldColour}        ╚══════════════════════════════════════════╝${endColour}"
    fi
    echo
}

print_warning() {
    echo -e "${orangeColour}╔══════════════════════════════════════════════════════════════╗${endColour}"
    echo -e "${orangeColour}║  ⚠  CONTENT WARNING — READ THIS OR CRY ABOUT IT LATER  ⚠     ║${endColour}"
    echo -e "${orangeColour}╠══════════════════════════════════════════════════════════════╣${endColour}"
    echo -e "${orangeColour}║  This game is deliberately immature, offensive, and wrong.   ║${endColour}"
    echo -e "${orangeColour}║  It roasts operating systems and the people who run them.    ║${endColour}"
    echo -e "${orangeColour}║  If you need safe spaces, touch grass and close this tab.    ║${endColour}"
    echo -e "${orangeColour}║  Proceeding means you consent to maximum cringe.             ║${endColour}"
    if [[ "$HARDMODE" == true ]]; then
        echo -e "${redColour}║  HARDMODE: Extra questions. Extra pain. Extra achievements.  ║${endColour}"
    fi
    echo -e "${orangeColour}╚══════════════════════════════════════════════════════════════╝${endColour}"
    echo
}

print_usage() {
    print_banner
    echo -e "${yellowColour}Usage:${endColour}"
    echo -e "  ./${SCRIPT_NAME} [--hardmode|-H] <operating_system>"
    echo -e "  ./${SCRIPT_NAME} --list|-l"
    echo -e "  ./${SCRIPT_NAME} --help|-h"
    echo
    echo -e "${cyanColour}Examples:${endColour}"
    echo -e "  ./${SCRIPT_NAME} arch"
    echo -e "  ./${SCRIPT_NAME} --hardmode blackarch"
    echo -e "  ./${SCRIPT_NAME} -H windows11"
    echo
    echo -e "${hotpinkColour}Flags:${endColour}"
    echo -e "  --hardmode, -H   Unlock the gauntlet. Boss fight. Epic certificate."
    echo -e "  --list, -l       Dump supported OS names (not exhaustive, we're lazy)."
    echo
    echo -e "${darkgrayColour}Satire only. Your distro does not define your worth or identity. Well maybe it does a little bit. Penalized for uppercase and spaces.${endColour}"
}

print_distro_list() {
    print_banner
    echo -e "${cyanColour}─── DISTRO DATABASE (partial, alphabet soup edition) ───${endColour}"
    cat <<'EOF'
  1337 tier vibes    : arch, blackarch, lfs, plan9, templeos, qubes, tails, whonix
  anon paranoia      : kodachi, septor, whonix, qubes, telegraph
  arch purgatory     : manjaro, garuda, artix, endeavouros, gentoo, nixos, void, fedora...
  enterprise cope    : rhel, rocky, almalinux, oraclelinux, centos
  retro legends      : dos, win98, winxp, plan9, haiku, amigaos (try it)
  noob bonfire       : ubuntu, kali, windows, windows11, chromebook, wsl, termux
  chaos gremlins     : hannahmontana, amogos, puppylinux, redstar, kolibrios
  you made this up   : anything else — algorithm improvises disrespect
EOF
    echo
    echo -e "${yellowColour}Tip:${endColour} lowercase, no spaces. Use --hardmode for maximum suffering."
}

parse_args() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --hardmode|-H) HARDMODE=true; shift ;;
            --help|-h) print_usage; exit 0 ;;
            --list|-l) print_distro_list; exit 0 ;;
            -*) echo -e "${redColour}[!] Unknown flag: $1${endColour}"; print_usage; exit 1 ;;
            *)
                if [[ -n "$OS_INPUT" ]]; then
                    echo -e "${redColour}[!] One OS at a time, hero.${endColour}"
                    exit 1
                fi
                OS_INPUT="$1"
                shift
                ;;
        esac
    done
}

confirm_or_quit() {
    local prompt="Enter the gauntlet anyway? (y/n): "
    [[ "$HARDMODE" == true ]] && prompt="HARDMODE waivers your dignity. Proceed? (y/n): "
    local confirm=""
    read -r -p "$(echo -e "${yellowColour}${prompt}${endColour}")" confirm
    if [[ ! "$confirm" =~ ^([yY]|yes|YES|Yes)$ ]]; then
        echo -e "${redColour}You folded like a default-deny firewall with port 3389 open.${endColour}"
        exit 1
    fi
    echo
}

bonus_interrogation() {
    local shell_choice="" editor_choice="" sudo_habit=""

    echo -e "${violetColour}─── BONUS INTERROGATION (the algorithm is watching) ───${endColour}"
    read -r -p "$(echo -e "${cyanColour}Primary shell? (bash/zsh/fish/powershell/idk): ${endColour}")" shell_choice
    shell_choice="${shell_choice,,}"

    case "$shell_choice" in
        zsh) adjust_score 150; add_achievement "OhLawdHeCominWithThePlugins"
            echo -e "${limeColour}Zsh. +150. Your .zshrc is 900 lines. We know.${endColour}" ;;
        fish) adjust_score 50; add_achievement "FriendlyButConfused"
            echo -e "${lightcyanColour}Fish? Bold. POSIX lawyers crying.${endColour}" ;;
        bash) adjust_score 100; add_achievement "OldReliableTrauma"
            echo -e "${greenColour}Bash. Classic. Aliases for aliases.${endColour}" ;;
        powershell|pwsh) adjust_score -40; add_achievement "Get-Noob -Force"
            echo -e "${redColour}PowerShell on Linux?! -40.${endColour}" ;;
        *) adjust_score -2000; add_achievement "Shell? What Shell?"
            echo -e "${redColour}-2000. Unknown shell. Kali hostname energy. Suspicious. Judged anyway.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${cyanColour}Editor? (vim/nvim/emacs/nano/code/cursor/notepad): ${endColour}")" editor_choice
    editor_choice="${editor_choice,,}"

    case "$editor_choice" in
        vim|nvim|vi) adjust_score 2500; add_achievement "CannotExitVimSince2009"
            echo -e "${goldColour}+2500. Super Bonus Unlocked. Vim gang. Its modal unprovoked. You are a coding god.${endColour}" ;;
        emacs) adjust_score 3000; add_achievement "OperatingSystemDisguisedAsEditor"
            echo -e "${goldColour}+3000. Super Bonus Unlocked. Emacs. Mail client included. Trauma included. You are a coding god.${endColour}" ;;
        nano) adjust_score -150; add_achievement "CtrlOCtrlXAndPray"
            echo -e "${yellowColour}-150. Nano. Honest. Judged anyway.${endColour}" ;;
        code|codium|cursor) adjust_score 1000; add_achievement "AIIsMyCopilotAndMyCopium"
            echo -e "${goldColour}+1000. Bonus Unlocked. Modern IDE. Bleeding edge copium. You are a coding god.${endColour}" ;;
        visualstudio|vscode|code-oss) adjust_score -50; add_achievement "VisualStudioIsTheBestEditor"
            echo -e "${redColour}-50. VS Code. Theme collection detected. You are a text editor god. Judged anyway.${endColour}" ;;
        notepad|notepad++) adjust_score 200; add_achievement "EditsConfigWithNotepad"
            echo -e "${coralColour}+200. Notepad?! Hard mode human. Respect. You are a text editor god.${endColour}" ;;
        mousepad|mousepad++) adjust_score 1000; add_achievement "MousepadIsTheBestEditor"
            echo -e "${coralColour}+1000. Bonus Unlocked. Mousepad. Old school stubborn. You are a text editor god.${endColour}" ;;
        *) adjust_score -1000; add_achievement "MysteryEditor"
            echo -e "${redColour}-1000. Unknown editor. Still judged. Suspicious.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${cyanColour}Run unknown scripts with sudo? (yes/no/sometimes): ${endColour}")" sudo_habit
    sudo_habit="${sudo_habit,,}"

    case "$sudo_habit" in
        yes|y|always|daily) adjust_score -500; add_achievement "curlPipeBashSpeedrunAny%"
            echo -e "${redColour}SUDO EVERYTHING?! -500. CVE with a hostname.${endColour}" ;;
        sometimes|maybe|idk) adjust_score -20; add_achievement "TrustMeBroInstaller"
            echo -e "${orangeColour}Sometimes?! -20. Works on my machine.${endColour}" ;;
        no|n|never) adjust_score 20; add_achievement "LeastPrivilegeLegend"
            echo -e "${greenColour}Discipline. +20. Rare.${endColour}" ;;
    esac
    echo
}

hardmode_interrogation() {
    local curl_bash="" hostname_kali="" dotfiles="" prod_lab="" read_source="" terminals="" incident=""
    local note_taking_app="" best_language_to_use=""

    echo -e "${redColour}╔══════════════════════════════════════════════════════════════╗${endColour}"
    echo -e "${redColour}║           HARDMODE GAUNTLET — ANSWER OR PERISH               ║${endColour}"
    echo -e "${redColour}╚══════════════════════════════════════════════════════════════╝${endColour}"
    echo

    read -r -p "$(echo -e "${hotpinkColour}Ever run: curl something | bash ? (yes/no/once): ${endColour}")" curl_bash
    curl_bash="${curl_bash,,}"
    case "$curl_bash" in
        yes|y|always) adjust_score -1000; add_achievement "PipeToBashFinalBoss"
            echo -e "${redColour}-1000. Your machine trusts strangers. Bold.${endColour}" ;;
        once|one|1) adjust_score -40; add_achievement "JustTheOnceCopium"
            echo -e "${orangeColour}-40. 'Just once' is how malware says hello.${endColour}" ;;
        *) adjust_score 25; add_achievement "ReadsBeforePiping"
            echo -e "${greenColour}+25. Suspiciously responsible. Boring but safe.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${hotpinkColour}Hostname still 'kali' on a Kali box? (yes/no/idk): ${endColour}")" hostname_kali
    hostname_kali="${hostname_kali,,}"
    case "$hostname_kali" in
        yes|y) adjust_score -350; add_achievement "DefaultHostnameWarrior"
            echo -e "${redColour}-350. Coffee shop broadcast mode.${endColour}" ;;
        idk|maybe) adjust_score -15; add_achievement "ForgotOwnHostname"
            echo -e "${redColour}-15. Don't know your hostname? Sus.${endColour}" ;;
        *) adjust_score 15; add_achievement "RenamedLikeAnAdult"
            echo -e "${greenColour}+15. You changed it. Growth.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${hotpinkColour}Dotfile lines total? (0-50 / 51-500 / 500+ / what dotfiles): ${endColour}")" dotfiles
    dotfiles="${dotfiles,,}"
    case "$dotfiles" in
        *500*|500+) adjust_score 40; add_achievement "DotfileAutismMaxxing"
            echo -e "${limeColour}+40. 500+ lines. Your config IS the project.${endColour}" ;;
        *51*|51-500|100|200|300) adjust_score 20; add_achievement "RespectableRice"
            echo -e "${cyanColour}+20. Mid rice. Acceptable.${endColour}" ;;
        *what*|none|0) adjust_score -20; add_achievement "StockDefaultsCoward"
            echo -e "${darkgrayColour}-20. No dotfiles? Living dangerously default.${endColour}" ;;
        *) adjust_score 5; add_achievement "MinimalistMaybe"
            echo -e "${whiteColour}+5. Small dotfiles. Zen or lazy?${endColour}" ;;
    esac

    read -r -p "$(echo -e "${hotpinkColour}Said it is just a lab in production? (yes/no/i AM prod): ${endColour}")" prod_lab
    prod_lab="${prod_lab,,}"
    case "$prod_lab" in
        yes|y|definitely) adjust_score -80; add_achievement "LabInProdSpeedrun"
            echo -e "${redColour}-80. Famous last words. Incident ticket opened.${endColour}" ;;
        *i*am*|iam) adjust_score -120; add_achievement "ProductionIsMyPersonality"
            echo -e "${redColour}-120. YOU ARE THE INCIDENT. HR has questions.${endColour}" ;;
        *) adjust_score 30; add_achievement "ProdDiscipline"
            echo -e "${greenColour}+30. Separation of concerns. Rare.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${hotpinkColour}Read source before running random scripts? (always/sometimes/lolno): ${endColour}")" read_source
    read_source="${read_source,,}"
    case "$read_source" in
        always|yes) adjust_score 35; add_achievement "ActuallyReadsCode"
            echo -e "${springColour}+35. Paranoia justified.${endColour}" ;;
        sometimes|maybe) adjust_score 0; add_achievement "TrustButVerifySometimes"
            echo -e "${yellowColour}0. Schrödinger's security. Not penalized for honesty.${endColour}" ;;
        lolno|no|n|never) adjust_score -450; add_achievement "YOLOExecutionPolicy"
            echo -e "${redColour}-450. YOLO Execution Policy. Classic.${endColour}" ;;
        *) adjust_score -450; add_achievement "YOLOExecutionPolicy"
            echo -e "${redColour}-450. Other reason not to read source. Suspicious. Judged anyway.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${hotpinkColour}Idle terminal tabs/windows? (0-1 / 2-5 / 6-20 / my WM IS terminals): ${endColour}")" terminals
    terminals="${terminals,,}"
    case "$terminals" in
        *wm*|*is*terminal*) adjust_score 50; add_achievement "TerminalNative"
            echo -e "${greenColour}+50. Your WM IS terminals. Ascended.${endColour}" ;;
        *21*|21) adjust_score -500; add_achievement "TabclickingAddict"
            echo -e "${redColour}-500. Seek professional help. Sus. Slow down junior. Judged anyway.${endColour}" ;;
        *20*|20) adjust_score -400; add_achievement "TabclickingAddict"
            echo -e "${redColour}-400. Seek professional help. Sus. Slow down junior. Judged anyway.${endColour}" ;;
        *19*|19) adjust_score -300; add_achievement "TabclickingAddict"
            echo -e "${redColour}-300. Seek professional help. Sus. Slow down junior. Judged anyway.${endColour}" ;;
        *18*|18) adjust_score -200; add_achievement "TabclickingAddict"
            echo -e "${redColour}-200. Seek professional help. Sus. Slow down junior. Judged anyway.${endColour}" ;;
        *17*|17) adjust_score -100; add_achievement "TabclickingAddict"
            echo -e "${redColour}-100. Seek professional help. Sus. Slow down junior. Judged anyway.${endColour}" ;;
        *16*|16) adjust_score 0; add_achievement "TabclickingAddict"
            echo -e "${yellowColour}0. Seek professional help. Sus. Slow down junior. Acceptable.${endColour}" ;;
        *15*|15) adjust_score 100; add_achievement "TabclickingAddict"
            echo -e "${redColour}+100. Seek professional help. Sus. Slow down junior. Acceptable.${endColour}" ;;
        *14*|14) adjust_score 200; add_achievement "TabclickingAddict"
            echo -e "${redColour}+200. Seek professional help. Sus. Slow down junior. Acceptable.${endColour}" ;;
        *13*|13) adjust_score 300; add_achievement "TabclickingAddict"
            echo -e "${redColour}+300. Seek professional help. Sus. Slow down junior. Acceptable.${endColour}" ;;
        *12*|12) adjust_score 1100; add_achievement "TabHoarderSupreme_extremesauce"
            echo -e "${redColour}1100 Twelve terminals. You are a multitasking god extremesauce.${endColour}" ;;
        *11*|11) adjust_score 1000; add_achievement "TabHoarderSupreme_extremesauce"
            echo -e "${redColour}1000 Eleven terminals. You are a multitasking god extremesauce.${endColour}" ;;
        *10*|10) adjust_score 900; add_achievement "TabHoarderSupreme_extremesauce"
            echo -e "${redColour}900 Ten terminals. You are a multitasking god extremesauce.${endColour}" ;;
        *9*|9) adjust_score 800; add_achievement "TabHoarderSupreme_extremesauce"
            echo -e "${redColour}800 Nine terminals. You are a multitasking god extremesauce.${endColour}" ;;
        *8*|8) adjust_score 700; add_achievement "TabHoarderSupreme_extremesauce"
            echo -e "${redColour}700 Eight terminals. You are a multitasking god extremesauce.${endColour}" ;;
        *7*|7) adjust_score 600; add_achievement "TabHoarderSupreme_extremesauce"
            echo -e "${redColour}600 Seven terminals. You are a multitasking god extremesauce.${endColour}" ;;
        *6*|6) adjust_score 500; add_achievement "TabHoarderSupreme"
            echo -e "${goldColour}+500. Six plus tabs. tmux cries.${endColour}" ;;
        *5*|5) adjust_score 300; add_achievement "TerminalMinimalist"
            echo -e "${greenColour}+300. Five terminals. You are on your way to becoming a multitasking god.${endColour}" ;;
        *4*|4) adjust_score 200; add_achievement "TerminalMinimalist"
            echo -e "${greenColour}+200. Four terminals. You are on your way to becoming a multitasking god.${endColour}" ;;
        *3*|3) adjust_score 100; add_achievement "TerminalMinimalist"
            echo -e "${greenColour}+100. Three terminals. You are on your way to becoming a multitasking god.${endColour}" ;;
        *1*|1) adjust_score -1000; add_achievement "TerminalMinimalist"
            echo -e "${redColour}-1000. One terminal. Simple. Sus. Normie alert. Judged anyway.${endColour}" ;;
        *2*|2) adjust_score 0; add_achievement "NormalHumanTabs"
            echo -e "${yellowColour}0. Respectable multitasking. You are a normal human.${endColour}" ;;
        *) adjust_score -500; add_achievement "SingleTerminalMinimalist"
            echo -e "${darkgrayColour}-500. One terminal. Simple. Sus. Normie alert. Judged anyway.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${hotpinkColour}Do you use a multiplexer, or highly customizable terminal emulator? (tmux, terminator, konsole, alacritty, kitty, xterm, screen, both.): ${endColour}")" incident
    incident="${incident,,}"
    case "$incident" in
        tmux) adjust_score 2000; add_achievement "TmuxGangRiseUp"
            echo -e "${goldColour}+2000. Super Bonus Unlocked. tmux. Sessions persist. So does trauma. You are a terminal god + Ricing + Hacking God.${endColour}" ;;
        screen) adjust_score -1500; add_achievement "ScreenFossil"
            echo -e "${redColour}-1500. screen. Retro. Respect. Sus. Judged anyway.${endColour}" ;;
        terminator) adjust_score 100; add_achievement "TerminatorGangRiseUp"
            echo -e "${greenColour}+100. Bonus Unlocked. terminator. Sessions persist. So does trauma. You are a terminal god.${endColour}" ;;
        konsole) adjust_score 1000; add_achievement "KonsoleGangRiseUp"
            echo -e "${greenColour}+100. Bonus Unlocked. konsole. Sessions persist. So does trauma. You are a terminal god.${endColour}" ;;
        alacritty) adjust_score 2000; add_achievement "AlacrittyGangRiseUp"
            echo -e "${goldColour}+2000. Bonus Unlocked.(Ricing God) alacritty. Sessions persist. So does trauma. You are a terminal + Ricing God.${endColour}" ;;
        kitty) adjust_score 2000; add_achievement "KittyGangRiseUp"
            echo -e "${goldColour}+2000. Bonus Unlocked.(Ricing God + Ghost h@x0r God) kitty. Sessions persist. So does trauma. You are a terminal + Ricing + Ghost h@x0r God.${endColour}" ;;
        xterm) adjust_score 1000; add_achievement "XtermGangRiseUp"
            echo -e "${greenColour}+1000. Bonus Unlocked. xterm. Sessions persist. So does trauma. You are a ghost h@x0r god.${endColour}" ;;
        hyperland) adjust_score 2000; add_achievement "HyperlandGangRiseUp"
            echo -e "${goldColour}+2000. Bonus Unlocked. hyperland. Sessions persist. So does trauma. You are a terminal god + Ricing God.${endColour}" ;;
        all*|both*|always*|yes*|y*) adjust_score 1000; add_achievement "AllTerminalGods"
            echo -e "${greenColour}+1000. Suspicious, but you are a still a terminal god.${endColour}" ;;
        no*|never*|n*|what*|none*|0*) adjust_score -1000; add_achievement "AllTerminalGodsRising"
            echo -e "${redColour}-1000. No multiplexer. Live dangerously. Suspicious. Judged anyway.${endColour}" ;;
        *) adjust_score -1000; add_achievement "NoSessionPersistence"
            echo -e "${redColour}-1000. No multiplexer. Live dangerously. Suspicious. Judged anyway.${endColour}" ;;
    esac

    read -r -p "$(echo -e "${hotpinkColour}What note taking app do you use? IDEs and text editors are not allowed. (obsidian/notion/tiddlywiki/cherrytree/other): ${endColour}")" note_taking_app
    note_taking_app="${note_taking_app,,}"
    case "$note_taking_app" in
        obsidian) adjust_score 2000; add_achievement "ObsidianGangRiseUp"
            echo -e "${goldColour}+2000. Super Bonus Unlocked. obsidian. Obsidian is the best note taking app ever created. You are a note taking god.${endColour}" ;;
        notion) adjust_score 1000; add_achievement "NotionFossil"
            echo -e "${goldColour}+1000. Bonus Unlocked. notion. Notion is the best note taking app. You are a note taking god.${endColour}" ;;
        tiddlywiki) adjust_score 50; add_achievement "MultiplexedChaos"
            echo -e "${limeColour}+50. tiddlywiki. Tiddlywiki is the best note taking app.${endColour}" ;;
        cherrytree) adjust_score 50; add_achievement "CherryTreeGangRiseUp"
            echo -e "${greenColour}+50. cherrytree. Cherrytree is the best note taking app. Gives you the side eye.${endColour}" ;;
        evernote) adjust_score 50; add_achievement "EvernoteGangRiseUp"
            echo -e "${greenColour}+50. evernote. Evernote is acceptable. Gives you the side eye.${endColour}" ;;
        other) adjust_score -1000; add_achievement "NoSessionPersistence"
            echo -e "${redColour}-1000. Other note taking app. Might be a text editor or a note taking app. Judged anyway.${endColour}" ;;
        *) adjust_score -1000; add_achievement "NoSessionPersistence"
            echo -e "${redColour}-1000. Other note taking app. Might be a text editor or a note taking app. Judged anyway.${endColour}" ;;
    esac
    read -r -p "$(echo -e "${hotpinkColour}Do you know a language? If so name it.${endColour}")" best_language_to_use
    best_language_to_use="${best_language_to_use,,}"
    case "$best_language_to_use" in
        none) adjust_score -2000; add_achievement "NoobInDenial"
            echo -e "${redColour}-2000. No language. Not too late to learn. Still judging you.${endColour}" ;;
        no) adjust_score -2000; add_achievement "AngryNoob"
            echo -e "${redColour}-2000. No language. Take a nap. Anger management is required. Still judging you.${endColour}" ;;
        awk) adjust_score +200; add_achievement "AwkGangRiseUp"
            echo -e "${greenColour}+200. Bonus Unlocked. Not really a language, but awk can be very complex and useful. You are a coding god.${endColour}" ;;
        sed) adjust_score +100; add_achievement "SedGangRiseUp"
            echo -e "${greenColour}+100. Sorry, sed is not a language. You are still a coding god.${endColour}" ;;
        python) adjust_score +1000; add_achievement "PythonGangRiseUp"
            echo -e "${greenColour}+1000. Bonus Unlocked. Python is everywhere. Python is the best language to use. You are a coding god.${endColour}" ;;
        bash) adjust_score +1000; add_achievement "BashFossil"
                echo -e "${goldColour}+1000. Bonus Unlocked. Bash is the best language to use for scripting. You are a coding god.${endColour}" ;;
        perl) adjust_score +1000; add_achievement "MultiplexedChaos"
                echo -e "${goldColour}+1000. Bonus Unlocked. Original gangsters. Perl is the best language to use for scripting. You are a coding god.${endColour}" ;;
        ruby) adjust_score +100; add_achievement "MultiplexedChaos"
                echo -e "${greenColour}+100. ruby. Ruby is the best language to use.${endColour}" ;;
        c,clang,gcc,g++,gdb) adjust_score +10000; add_achievement "CPlusPlusLang GangRiseUp"
            echo -e "${goldColour}+10000. SuperBonus Unlocked. Original gangsters. You are a coding god.${endColour}" ;;
        c++,cplus,g++) adjust_score +10000; add_achievement "CPlusPlusLang GangRiseUp"
            echo -e "${goldColour}+10000. Super Bonus Unlocked. C++ is the best language to use. You are a coding god.${endColour}" ;;
        c#,csharp) adjust_score +100; add_achievement "C# GangRiseUp"
            echo -e "${greenColour}+100. Developed by Microsoft. You are still a coding god.${endColour}" ;;
        java) adjust_score +100; add_achievement "JavaLang GangRiseUp"
            echo -e "${greenColour}+100. Java is taught in schools, but you are still a coding god.${endColour}" ;;
        javascript) adjust_score +100; add_achievement "JavaScriptLang GangRiseUp"
            echo -e "${greenColour}+100. Not really a language, but you are still a coding god.${endColour}" ;;
        typescript) adjust_score +100; add_achievement "TypeScriptLang GangRiseUp"
            echo -e "${greenColour}+100. Everything was built in Typescript. You are a coding god.${endColour}" ;;
        go,golang) adjust_score +1000; add_achievement "GoLang GangRiseUp"
            echo -e "${goldColour}+1000. Go is the best language to use for backend development. You are a coding god. Bonus Unlocked.${endColour}" ;;
        rust) adjust_score +1000; add_achievement "RustLang GangRiseUp"
            echo -e "${goldColour}+1000. On the bleeding edge of programming. You are a coding god. Bonus Unlocked.${endColour}" ;;
        haskell) adjust_score +1000; add_achievement "HaskellLang GangRiseUp"
            echo -e "${goldColour}+1000. Math is hard. You are a coding god. Bonus Unlocked.${endColour}" ;;
        scala) adjust_score +100; add_achievement "Scala GangRiseUp"
            echo -e "${greenColour}+100. Scala is the best language to use. You are a coding god.${endColour}" ;;
        dart) adjust_score +100; add_achievement "DartLang GangRiseUp"
            echo -e "${greenColour}+10000. Dart is the best language to use. You are a god.${endColour}" ;;
        elixir) adjust_score +100; add_achievement "Elixir GangRiseUp"
            echo -e "${greenColour}+1000. Elixir is used for AI development. You are a coding god.${endColour}" ;;
        erlang) adjust_score +100; add_achievement "Erlang GangRiseUp"
            echo -e "${greenColour}-100. Erlang is for AI development. You are a coding god.${endColour}" ;;
        ocaml) adjust_score +100; add_achievement "OCaml GangRiseUp"
            echo -e "${greenColour}-100. OCaml is for AI development. You are a coding god.${endColour}" ;;
        prolog) adjust_score +100; add_achievement "Prolog GangRiseUp"
            echo -e "${greenColour}+100. Prolog is used for AI development. You are a coding god.${endColour}" ;;
        scheme) adjust_score +100; add_achievement "Scheme GangRiseUp"
            echo -e "${greenColour}+100. Scheme is the best language to use. You are a coding god.${endColour}" ;;
        lisp) adjust_score +100; add_achievement "Lisp GangRiseUp"
            echo -e "${greenColour}+100. Lisp is the best language to use. You are a coding god.${endColour}" ;;
        clojure) adjust_score +100; add_achievement "Clojure GangRiseUp"
            echo -e "${greenColour}+100. Clojure is the best language to use. You are a coding god.${endColour}" ;;
        elvish) adjust_score +100; add_achievement "Elvish GangRiseUp"
            echo -e "${greenColour}+100. Elvish is the best language to use. You are a coding god.${endColour}" ;;
        nix) adjust_score +100; add_achievement "Nix GangRiseUp"
            echo -e "${greenColour}+100. Nix is the best language to use. You are a coding god.${endColour}" ;;
        haskell) adjust_score +1000; add_achievement "Haskell GangRiseUp"
            echo -e "${goldColour}+1000. Bonus Unlocked. Haskell is the best language to use. You are a coding god.${endColour}" ;;
        scala) adjust_score +100; add_achievement "Scala GangRiseUp"
            echo -e "${greenColour}+100. Scala is the best language to use. You are a coding god. Bonus Unlocked.${endColour}" ;;
        lua) adjust_score +1000; add_achievement "Lua GangRiseUp"
            echo -e "${goldColour}+1000. Bonus Unlocked. You are nmap script writer.${endColour}" ;;
        kotlin) adjust_score +100; add_achievement "Kotlin GangRiseUp"
            echo -e "${greenColour}+100. Kotlin is the best language to use. You are a android developer.${endColour}" ;;
        assembly) adjust_score +10000; add_achievement "Assembly GangRiseUp"
            echo -e "${goldColour}+10000. Super Bonus unlocked. You are a coding god. We are not worthy.${endColour}" ;;
        spanish|french|german|italian|portuguese|russian|turkish|japanese|chinese|korean|indonesian|malay|thai|vietnamese|菲律宾语|印度尼西亚语|马来语|泰语|越南语) adjust_score -1000; add_achievement "MultilingualandConfused"
            echo -e "${redColour}-1000. We are talking about programming languages here wise guy. Suspicious. Judged anyway.${endColour}" ;;
        *) adjust_score -1000; add_achievement "OtherLanguage"
            echo -e "${redColour}-1000. Other language. Might be a text editor. Might be spanish. Suspicious. Judged anyway.${endColour}" ;;
    esac
    echo
}


hardmode_boss_fight() {
    local answer="" roll=0 boss_hp=3 player_hit=0

    echo -e "${magentaColour}╔══════════════════════════════════════════════════════════════╗${endColour}"
    echo -e "${magentaColour}║  BOSS FIGHT: THE ARCH WIKI GUARDIAN (d20 roll: $(roll_d20))      ║${endColour}"
    echo -e "${magentaColour}╚══════════════════════════════════════════════════════════════╝${endColour}"
    echo
    type_cringe "A hooded forum moderator blocks your path. 'Prove your 1337ness.'" "$hotpinkColour" 0.01
    echo

    roll=$((RANDOM % 3))
    case "$roll" in
        0)
            read -r -p "$(echo -e "${goldColour}Summoning ArchWiki Guardian: Type exactly: I USE ARCH BTW ${endColour}")" answer
            if [[ "$answer" == "I USE ARCH BTW" ]]; then
                player_hit=3; add_achievement "ArchWikiGuardianDefeated"
                adjust_score 1000; add_achievement "ArchWikiGuardianDefeated"
                echo -e "${limeColour}ArchWiki Guardian defeated. +1000 bonus 1337.${endColour}"
            else
                adjust_score -300000; add_achievement "FailedArchRitual"
                echo -e "${redColour}Wrong incantation. -300,000 penalty. You died. Git gud noob.${endColour}"
                exit 0
            fi
            ;;
        1)
            read -r -p "$(echo -e "${goldColour}Guardian: pacman or apt? (one word): ${endColour}")" answer
            answer="${answer,,}"
            if [[ "$answer" == "pacman" ]]; then
                player_hit=2; adjust_score 40; add_achievement "PacmanProphecyFulfilled"
                echo -e "${limeColour}+40. Correct. Guardian nods silently.${endColour}"
            else
                adjust_score -25; add_achievement "WrongPackageManager"
                echo -e "${redColour}-25. Guardian sighs in Pacman.${endColour}"
            fi
            ;;
        2)
            read -r -p "$(echo -e "${goldColour}Guardian: Is Gentoo a distro or a lifestyle? (distro/lifestyle/both): ${endColour}")" answer
            answer="${answer,,}"
            if [[ "$answer" == "both" || "$answer" == "lifestyle" ]]; then
                player_hit=3; adjust_score 50; add_achievement "GentooPhilosopher"
                echo -e "${limeColour}+50. Correct answer. You may pass.${endColour}"
            else
                adjust_score -15; add_achievement "GentooDenied"
                echo -e "${yellowColour}-15. Incomplete understanding. Compile harder.${endColour}"
            fi
            ;;
    esac

    if (( player_hit >= 2 )); then
        HARDMODE_CLEARED=true
        adjust_score 100
        add_achievement "HARDMODE_BOSS_CLEARED"
        echo -e "${goldColour}BOSS DEFEATED. +100 bonus 1337. Legendary cringe unlocked.${endColour}"
    fi
    echo
}

cert_row() {
    local text="$1"
    local width="${2:-66}"
    if ((${#text} > width)); then
        text="${text:0:$((width - 3))}..."
    fi
    printf "    ║%-${width}s║\n" "$text"
}

print_epic_certificate() {
    local stamp=$((RANDOM % 9000 + 1000))
    local width=66
    local border
    border=$(printf '═%.0s' {1..66})

    echo
    echo -e "${goldColour}"
    printf "    ╔%s╗\n" "$border"
    cert_row "" "$width"
    cert_row "     CERTIFICATE OF DUBIOUS 1337N355" "$width"
    cert_row "     ─────────────────────────────────" "$width"
    cert_row "     This document certifies that the bearer" "$width"
    cert_row "     survived HARDMODE and still ran this script." "$width"
    cert_row "" "$width"
    cert_row "     Final Score : ${LEET_SCORE}" "$width"
    cert_row "     Final Rank  : ${RANK}" "$width"
    cert_row "     OS Judged   : ${OS_INPUT}" "$width"
    cert_row "     Stamp #     : ${stamp}" "$width"
    cert_row "" "$width"
    cert_row "     Not valid in: court, HR, prod, or reality." "$width"
    cert_row "" "$width"
    printf "    ╚%s╝\n" "$border"
    echo -e "${endColour}"
    type_cringe "Signed: The Algorithm (unverified)" "$violetColour" 0.025
    echo
}

update_rank() {
    if (( LEET_SCORE >= 1000 )); then
        RANK="Transcendent /etc/motd Entity"
    elif (( LEET_SCORE >= 500 )); then
        RANK="Banned from r/unixporn for excessive quality"
    elif (( LEET_SCORE >= 200 )); then
        RANK="Cyber Deity (unverified on LinkedIn)"
    elif (( LEET_SCORE >= 120 )); then
        RANK="Terminal Warlock"
    elif (( LEET_SCORE >= 80 )); then
        RANK="Respectable Neckbeard"
    elif (( LEET_SCORE >= 40 )); then
        RANK="Mid-Tier Packet Whisperer"
    elif (( LEET_SCORE >= 0 )); then
        RANK="Tutorial Hell Survivor"
    elif (( LEET_SCORE >= -50 )); then
        RANK="Certified Script Kiddie"
    elif (( LEET_SCORE >= -200 )); then
        RANK="Walking Stack Overflow Comment Section"
    else
        RANK="Windows 11 Copilot Beta Tester (terminal)"
    fi
}

print_verdict_sheet() {
    local verdict="$1"
    local color="$2"
    local d20
    d20="$(roll_d20)"
    update_rank

    echo
    echo -e "${goldColour}╔══════════════════════════════════════════════════════════════╗${endColour}"
    echo -e "${goldColour}║                    OFFICIAL VERDICT SHEET                    ║${endColour}"
    [[ "$HARDMODE" == true ]] && echo -e "${hotpinkColour}║                      ⚡ HARDMODE ACTIVE ⚡                      ║${endColour}"
    echo -e "${goldColour}╚══════════════════════════════════════════════════════════════╝${endColour}"
    echo
    type_cringe "$verdict" "$color" 0.015
    echo
    echo -e "${darkgrayColour}Bonus roast (d20=$d20):${endColour} $(random_roast)"
    echo
    echo -e "${cyanColour}─── 1337 STAT BLOCK ───${endColour}"
    echo -e "  OS submitted     : ${yellowColour}${OS_INPUT}${endColour}"
    echo -e "  Mode             : ${hotpinkColour}$([[ "$HARDMODE" == true ]] && echo HARDMODE || echo Normal)${endColour}"
    echo -e "  1337 Score       : ${limeColour}${LEET_SCORE}${endColour} / 9999"
    echo -e "  Rank             : ${hotpinkColour}${RANK}${endColour}"
    echo -e "  Credibility      : ${darkgrayColour}$((RANDOM % 3 + 1))% (peer-reviewed by nobody)${endColour}"
    echo -e "  Ego              : ${orangeColour}$((RANDOM % 100 + 9000))%${endColour}"
    echo -e "  Touch grass stat : ${springColour}DEFICIENT${endColour}"
    echo -e "  Hardmode cleared : ${goldColour}$([[ "$HARDMODE_CLEARED" == true ]] && echo YES || echo not yet)${endColour}"

    if ((${#ACHIEVEMENTS[@]} > 0)); then
        echo
        echo -e "${purpleColour}─── ACHIEVEMENTS UNLOCKED (${#ACHIEVEMENTS[@]}) ───${endColour}"
        local ach
        for ach in "${ACHIEVEMENTS[@]}"; do
            echo -e "  ${goldColour}🏆${endColour} $ach"
        done
    fi
    echo
}

judge_os() {
    local os="$1"

    case "$os" in
        unix)
            adjust_score 80; add_achievement "BoughtFloppyDisksWithCash"
            print_verdict_sheet "OLD SCHOOL UNIX. Cloud meant smoke. Absolute fossil. Absolute 1337." "$goldColour" ;;
        commandovm|commando-vm|commando)
            adjust_score 60; add_achievement "RedTeamCosplayEngaged"
            print_verdict_sheet "CommandoVM? 1337 IF you're breaking things. Else cosplay with malware samples." "$yellowColour" ;;
        windows8|windows10|win8|win10)
            adjust_score 25; add_achievement "LegacyBloatSurvivor"
            print_verdict_sheet "1337 if hacked. NOT 1337 as daily driver. Tank to get milk." "$blueColour" ;;
        kodachi|septor|tails|whonix|qubes|qubesos|telegraph|parrotsec|parrot)
            adjust_score 150; add_achievement "WeAreAllGonnaMakeItAnon"
            print_verdict_sheet "NOT ONLY 1337 — YOU ARE ANON. Paranoid. Correct. Uninvited to parties." "$purpleColour" ;;
        mac|macbook|macbookpro|macbookair|airpad|apple|ios|ipad|macos|osx)
            adjust_score -10; add_achievement "PaidPremiumForLogo"
            print_verdict_sheet "Mac is fine. Not 1337. Expensive and shiny." "$blueColour" ;;
        freebsd)
            adjust_score 45; add_achievement "WhatIsThatAHaikuOS"
            print_verdict_sheet "FreeBSD? WTF is that? (Respectable. Secret 1337.)" "$cyanColour" ;;
        openbsd|netbsd|dragonfly)
            adjust_score 70; add_achievement "OneRemoteExploitIn30YearsMaybe"
            print_verdict_sheet "BSD variant. Quiet 1337. Pure contempt for defaults." "$lightcyanColour" ;;
        ubuntusatanicedition|satanicedition|ubuntuse|ubuntu-se)
            adjust_score -666; add_achievement "ExorcismRequired"
            print_verdict_sheet "UBUNTU SATANIC EDITION?! Exorcism required. Be gone demon!" "$redColour" ;;
        arch|archlinux|archarm)
            adjust_score 200; add_achievement "IUseArchBTW_SpeedrunWR"
            print_verdict_sheet "I USE ARCH BTW!!! Maximum 1337. We hate that we respect it." "$cyanColour" ;;
        ubuntuchristianedition|christianedition|ubuntuce|ubuntu-ce)
            adjust_score 100; add_achievement "GodBlessThisKernel"
            print_verdict_sheet "Ubuntu Christian Edition? 1337 AND God bless you. Holy apt sources." "$springColour" ;;
        blackarch)
            adjust_score 250; add_achievement "BlackArchGoBrrrr"
            print_verdict_sheet "BLACKARCH RULES!!! DRIPPING WITH 1337N355!!! 900GB of tools never opened." "$purpleColour" ;;
        garuda|arcolinux|artix|calamity|archcraft|archlabs)
            adjust_score 120; add_achievement "ArchWithTrainingWheels"
            print_verdict_sheet "Arch derivative. Almost there. Say it: I USE ARCH BTW. Close enough." "$cyanColour" ;;
        rescatux|porteus|slackware|slack|nixos|nix|kubuntu|reactos|void|voidlinux|gentoo|fedora|opensuse|suse|elementary|elementaryos|nitrux|linuxmint|mint|pop!_os|pop_os|popos|endeavouros|solus|zorin|deepin|manjaro|sparky|devuan|peppermint|antix|mx|centosstream)
            adjust_score 55; add_achievement "AlmostArchEnergy"
            print_verdict_sheet "1337-ish. Prophecy says: SWITCH TO ARCH TODAY. Distro purgatory." "$yellowColour" ;;
        windows|backtrack|kali|ubuntu)
            adjust_score -80; add_achievement "DefaultUsernameKali"
            print_verdict_sheet "FLAMING RED HOT NEWBIE. Coffee shop Kali energy. Play again." "$redColour" ;;
        pureos|subgraph|blackbox|samuraiwtf|clearlinux|pentoo|cyborg|cyborghawk)
            adjust_score 20; add_achievement "NiceTrySecurityTheater"
            print_verdict_sheet "Security cosplay. Did NOT make top-tier 1337. Trophy revoked." "$blueColour" ;;
        hannahmontana|hannah|montana|hannahmontanaos|puppylinux|puppy|gecko)
            adjust_score 1337; add_achievement "ChaosGremlinSupreme"
            print_verdict_sheet "DEFINITELY special. Algorithm broke. Best girl OS." "$whiteColour" ;;
        amogos|amogus|sus|amongus)
            adjust_score 420; add_achievement "VerySusCertified"
            print_verdict_sheet "Very SUS. Still 1337. Emergency meeting at /dev/null." "$hotpinkColour" ;;
        windows98|win98|windowsxp|winxp|windows2000|win2k|windowsvista|winvista|win95|windows95)
            adjust_score 90; add_achievement "RetroWareGrandpa"
            print_verdict_sheet "Upgrade to Linux. Retro 1337 unlocked. CVEs as lifestyle." "$whiteColour" ;;
        windows11|win11)
            adjust_score -200; add_achievement "TelemetryEnjoyer"
            print_verdict_sheet "ULTRAAAAAAA COMBO NOOB!!! Copilot in soul. Ads in BIOS. F." "$redColour" ;;
        debian|vanilladebian)
            adjust_score 85; add_achievement "StableLikeMyCoping"
            print_verdict_sheet "Vanilla Debian. Quietly 1337. Server room respects you." "$blueColour" ;;
        chrome|chromebook|chromeos|android|google|googleos|chromeflex)
            adjust_score -300; add_achievement "NPCModeActivated"
            print_verdict_sheet "NEWBIE TARD AWARD. More NPC than Win11. Alphabet owns your soul." "$redColour" ;;
        alpine|alpinelinux)
            adjust_score 65; add_achievement "DockerfileWarrior"
            print_verdict_sheet "Alpine. Musl scars. Container goblin 1337." "$lightblueColour" ;;
        redhat|rhel|rocky|almalinux|oraclelinux|scientific)
            adjust_score 40; add_achievement "EnterpriseBilledByTheHour"
            print_verdict_sheet "Enterprise Linux. 1337 if paid. Else compliance cosplay." "$goldColour" ;;
        steamos|steamos|bazzite|nobara|chimera|chimeraos)
            adjust_score 35; add_achievement "GamingOnLinuxWithoutShame"
            print_verdict_sheet "Gaming Linux. 1337 for frames. Still roasted." "$violetColour" ;;
        plan9|plan9frombelllabs|9front)
            adjust_score 999; add_achievement "WhatYearIsIt"
            print_verdict_sheet "PLAN 9?! Time traveler. Illegal 1337. Doctors hate you." "$magentaColour" ;;
        templeos|temple)
            adjust_score 777; add_achievement "HolyCUnironically"
            print_verdict_sheet "TempleOS? God's OS. Elephant explained CIA. No questions." "$goldColour" ;;
        haiku|beos)
            adjust_score 88; add_achievement "ForgottenOSArcheologist"
            print_verdict_sheet "Haiku/BeOS? Museum 1337. Nobody heard of you." "$coralColour" ;;
        lfs|linuxfromscratch)
            adjust_score 180; add_achievement "CompiledEgoFromSource"
            print_verdict_sheet "Linux From Scratch?! Built pain by hand. Touch grass denied." "$limeColour" ;;
        msdos|dos|freedos|drdos)
            adjust_score 69; add_achievement "640KoughtToBeEnough"
            print_verdict_sheet "DOS?! Ancient warrior. AUTOEXEC.BAT trauma." "$darkgrayColour" ;;
        wsl|wsl2|wsl1)
            adjust_score -60; add_achievement "LinuxIsJustAFeature"
            print_verdict_sheet "WSL?! Linux cosplay inside Windows. Training wheels on training wheels." "$orangeColour" ;;
        termux|androidtermux)
            adjust_score -40; add_achievement "HackerInMyPocket"
            print_verdict_sheet "Termux on phone? Hacker aesthetic. Tiny keyboard. Big dreams." "$yellowColour" ;;
        proxmox|truenas|freenas|unraid|xenserver|esxi|vmware|hyperv|hyper-v)
            adjust_score 75; add_achievement "HomelabWarlord"
            print_verdict_sheet "Hypervisor/homelab OS. 1337 infra. Your power bill is the flex." "$lightblueColour" ;;
        openwrt|pfsense|opnsense|vyos|routeros|mikrotik)
            adjust_score 95; add_achievement "PacketsFearMe"
            print_verdict_sheet "Router/firewall OS. Network goblin 1337. ISP hates you." "$springColour" ;;
        raspbian|raspberrypi|raspberry|pi|raspios)
            adjust_score 30; add_achievement "GPIOAndPray"
            print_verdict_sheet "Raspberry Pi OS. Maker 1337. SD card corruption builds character." "$coralColour" ;;
        tinycore|tinycorelinux|slitaz|puppy|damnsmall|dsl|kolibrios)
            adjust_score 110; add_achievement "SmallestDiskBiggestEgo"
            print_verdict_sheet "Tiny distro. Maximum stubborn. 1337 per megabyte." "$limeColour" ;;
        solaris|illumos|openindiana|aix|hpux)
            adjust_score 65; add_achievement "CorporateUnixDinosaur"
            print_verdict_sheet "Commercial Unix fossil. 1337 if still on payroll." "$goldColour" ;;
        gnu|hurd|gnuhurd)
            adjust_score 500; add_achievement "StallmanApprovedMaybe"
            print_verdict_sheet "GNU/Hurd?! The meme is real. Stallman nodding somewhere." "$magentaColour" ;;
        minix|morphos|amigaos|aros)
            adjust_score 150; add_achievement "RetroComputingLegend"
            print_verdict_sheet "Obscure vintage OS. Archaeologist 1337. Based." "$violetColour" ;;
        redstar|northkorea|nkos)
            adjust_score 666; add_achievement "BestKoreaKernel"
            print_verdict_sheet "Red Star OS?! geopolitical 1337. We have questions. No answers." "$redColour" ;;
        asahi|asahilinux)
            adjust_score 90; add_achievement "AppleSiliconRebel"
            print_verdict_sheet "Asahi Linux. Apple hardware traitor. Respect the port." "$springColour" ;;
        msys2|cygwin|mingw)
            adjust_score -30; add_achievement "WindowsWithExtraSteps"
            print_verdict_sheet "POSIX on Windows. Schizophrenic setup. We see you." "$blueColour" ;;
        coreos|fedora-coreos|flatcar|talos|kubernetes|k8s)
            adjust_score 70; add_achievement "CloudNativeTrauma"
            print_verdict_sheet "Immutable/cloud OS. YAML PTSD. 1337 if prod survived." "$lightcyanColour" ;;
        hirens|ophcrack|partedmagic|systemrescue|systemrescuecd)
            adjust_score 45; add_achievement "LiveUSBHero"
            print_verdict_sheet "Live rescue toolkit. 1337 when someone's PC is dying." "$yellowColour" ;;
        *)
            adjust_score -25; add_achievement "UnknownDistroDetected"
            print_verdict_sheet "Never heard of '${OS_INPUT}'. Lowercase. No spaces. Or copeOS." "$darkgrayColour" ;;
    esac
}

# --- Main ---
parse_args "$@"

if [[ -z "$OS_INPUT" ]]; then
    print_usage
    exit 1
fi

OS_LOWER="${OS_INPUT,,}"
OS_LOWER="${OS_LOWER// /}"
OS_LOWER="${OS_LOWER//\!/}"

print_banner
print_warning
confirm_or_quit

dramatic_pause "Consulting ancient forum posts"
dramatic_pause "Cross-referencing Arch Wiki elitism"
dramatic_pause "Calculating undeserved superiority"
if [[ "$HARDMODE" == true ]]; then
    dramatic_pause "Summoning the Hardmode Council"
fi

judge_os "$OS_LOWER"

echo -e "${yellowColour}Bonus judgment incoming. Lie and the algorithm knows.${endColour}"
bonus_interrogation

if [[ "$HARDMODE" == true ]]; then
    hardmode_interrogation
    hardmode_boss_fight
fi

update_rank

echo -e "${goldColour}--- FINAL ADJUSTED RANK ---${endColour}"
echo -e "  Final 1337 Score : ${limeColour}${LEET_SCORE}${endColour}"
echo -e "  Final Rank       : ${hotpinkColour}${RANK}${endColour}"
echo -e "  Achievements     : ${purpleColour}${#ACHIEVEMENTS[@]}${endColour}"

if [[ "$HARDMODE" == true && "$HARDMODE_CLEARED" == true ]]; then
    print_epic_certificate
    echo -e "${limeColour}HARDMODE CLEARED. You are officially cringe-certified. Post on GitHub immediately.${endColour}"
elif [[ "$HARDMODE" == true ]]; then
    echo -e "${orangeColour}HARDMODE incomplete. Boss still judging you. Run again. Git gud.${endColour}"
fi

echo
echo -e "${cyanColour}Thanks for playing. Go touch grass. Or compile it from source.${endColour}"
