#!/usr/bin/env bash
# tkself.sh HOST : tkEdit's own test programs (core, designer, and the editor's self-test) on this tree's toolchain
H=$1; R=$PWD; T=$R/toolchains/tiko-$H; F=$(mktemp); 
if [ $H = windows ]; then sed 's/timeout -k 10 300/timeout -k 10 1500/; s/head -20/head -60/' tkedit/tools/test-win.sh > tkedit/tools/ci-self.sh; export TIKO=$T/tiko.exe; timeout 2400 bash tkedit/tools/ci-self.sh > $F 2>&1; rc=$?
else sed 's/timeout -k 10 300/timeout -k 10 1500/; s/head -20/head -60/; s/ wayland/ x11/' tkedit/tools/test-linux.sh > tkedit/tools/ci-self.sh; export TIKO=$T/bin/tiko; [ -x $TIKO ] || export TIKO=$T/tiko; export TK_LINUX_LIB=$R/pkg/vendor/SDL3/lib; timeout 2400 xvfb-run -a -s "-screen 0 1600x1000x24" bash tkedit/tools/ci-self.sh > $F 2>&1; rc=$?; fi
echo "=== SELFTEST rc=$rc"; cut -c1-300 $F | tail -200; echo "=== SELFTEST END"
