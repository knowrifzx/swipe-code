#!/system/bin/sh

case $1 in
-1)
    swipe_flick_kanan() { input swipe 540 1200 940 1200 1 2>/dev/null; }
    swipe_flick_kiri() { input swipe 540 1200 140 1200 1 2>/dev/null; }
    swipe_flick_atas() { input swipe 540 1200 540 400 1 2>/dev/null; }
    swipe_flick_bawah() { input swipe 540 1200 540 2000 1 2>/dev/null; }
    swipe_aim_kanan() { input swipe 540 1200 640 1200 30 2>/dev/null; }
    swipe_aim_kiri() { input swipe 540 1200 440 1200 30 2>/dev/null; }
    swipe_aim_atas() { input swipe 540 1200 540 1100 30 2>/dev/null; }
    swipe_aim_bawah() { input swipe 540 1200 540 1300 30 2>/dev/null; }
    swipe_turn_180_kanan() { input swipe 540 1200 940 1200 70 2>/dev/null; }
    swipe_turn_180_kiri() { input swipe 540 1200 140 1200 70 2>/dev/null; }
    swipe_jitter() { for i in 1 2 3 4 5; do input swipe 540 1200 550 1190 8 2>/dev/null; input swipe 540 1200 530 1210 8 2>/dev/null; done }
    swipe_tracking() { for i in 1 2 3; do input swipe 540 1200 590 1150 12 2>/dev/null; input swipe 540 1200 490 1250 12 2>/dev/null; done }
    tap_shoot() { input tap 1000 2000 2>/dev/null; }
    tap_jump() { input tap 100 2000 2>/dev/null; }
    tap_crouch() { input tap 200 2100 2>/dev/null; }
    tap_prone() { input tap 300 2200 2>/dev/null; }
    tap_medkit() { input tap 900 2200 2>/dev/null; }
    tap_grenade() { input tap 800 2200 2>/dev/null; }
    tap_map() { input tap 100 200 2>/dev/null; }
    echo "functions started"
    ;;

-2)
    unset -f swipe_flick_kanan swipe_flick_kiri swipe_flick_atas swipe_flick_bawah swipe_aim_kanan swipe_aim_kiri swipe_aim_atas swipe_aim_bawah swipe_turn_180_kanan swipe_turn_180_kiri swipe_jitter swipe_tracking tap_shoot tap_jump tap_crouch tap_prone tap_medkit tap_grenade tap_map
    echo "functions removed"
    ;;

*)
    echo "usage: sh /sdcard/swipe.sh -1 (start) | -2 (remove)"
    ;;
esac