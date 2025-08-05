# Generate disable-checked table
for x in $(seq 0 6); do
    for y in $(seq 0 5); do
        echo -n "input[id$='$x$y']:checked ~ * [for$='$x$y'],";
    done
    echo
done

# Generate palyer turn
for n in $(seq 42); do
    for i in $(seq $n); do
        echo -n ':checked ~ '
    done
    [ $((n % 2)) -eq 0 ] && p=a || p=b
    echo "* .p$p {--z: $n}"
done

# Generate SVG path
for y in $(seq 0 5); do
    for x in $(seq 0 6); do
        [ $x -le 3 ] && echo "<path id=\"sh$x$y\" d=\"M$((x*100+50)),$((y*100+50)) $((x*100+350)),$((y*100+50))\" />"
        [ $y -le 2 ] && echo "<path id=\"sv$x$y\" d=\"M$((x*100+50)),$((y*100+50)) $((x*100+50)),$((y*100+350))\" />"
        [ $x -le 3 -a $y -le 2 ] && echo "<path id=\"sd$x$y\" d=\"M$((x*100+50)),$((y*100+50)) $((x*100+350)),$((y*100+350))\" />"
        [ $x -le 3 -a $y -ge 3 ] && echo "<path id=\"sd$x$y\" d=\"M$((x*100+50)),$((y*100+50)) $((x*100+350)),$((y*100-250))\" />"
    done
done

# Generate win condition
rule() {
    p=$1
    sx=$2
    sy=$3
    dx=$4
    dy=$5
    for i in $(seq 0 3); do
        echo -n "#i$p$((sx+dx*i))$((sy+dy*i)):checked"
        [ $i -lt 3 ] && echo -n " ~ "
    done
}

check_win() {
    rule a $1 $2 $3 $4; echo -n ","
    rule b $1 $2 $3 $4; echo "{&~ * #$5$1$2 {display: block} &~ * [class^=p] {display: none}}"
}

for y in $(seq 0 5); do
    for x in $(seq 0 6); do
        [ $x -le 3 ] && check_win $x $y 1 0 sh
        [ $y -le 2 ] && check_win $x $y 0 1 sv
        [ $x -le 3 -a $y -le 2 ] && check_win $x $y 1 1 sd
        [ $x -le 3 -a $y -ge 3 ] && check_win $x $y 1 -1 sd
    done
done
