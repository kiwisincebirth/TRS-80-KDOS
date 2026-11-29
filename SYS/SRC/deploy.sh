#!/bin/zsh
set -e

#echo BUILD

#echo Building BOOT
#./zmac boot.z --oo lst,cim,cmd,hex
#
#echo Building SYS0
#./zmac sys0f.z --zmac --oo lst,cmd
#./zmac sys0p.z --zmac --oo lst,cmd
#
#echo Building OVERLAY\'s
#./zmac overlayb.z --oo lst,cim
#./zmac overlayc.z --oo lst,cim
#./zmac overlayd.z --oo lst,cim
#./zmac overlaye.z --oo lst,cim
#./zmac overlayf.z --oo lst,cim
#./zmac overlayg.z --oo lst,cim
#./zmac overlayh.z --oo lst,cim
#./zmac overlayi.z --oo lst,cim
#./zmac overlayl.z --oo lst,cim
#./zmac overlayo.z --oo lst,cim
#./zmac overlayp.z --oo lst,cim
#./zmac overlayt.z --oo lst,cim
#
#echo Building Keyboard
#./zmac keyboard.z --oo lst,cmd,hex
#
#echo DEPLOY
#echo Copying Files to Parent
#
#cp zout/boot.cmd     ../../frehd.rom
#cp zout/boot.cim     ../BOOT.SYS
#cp zout/sys0p.cmd    ../SYSP.sys
#cp zout/sys0f.cmd    ../SYS0.sys
#cp zout/overlayb.cim ../overlayb.sys
#cp zout/overlayc.cim ../overlayc.sys
#cp zout/overlayd.cim ../overlayd.sys
#cp zout/overlaye.cim ../overlaye.sys
#cp zout/overlayf.cim ../overlayf.sys
#cp zout/overlayg.cim ../overlayg.sys
#cp zout/overlayh.cim ../overlayh.sys
#cp zout/overlayi.cim ../overlayi.sys
#cp zout/overlayl.cim ../overlayl.sys
#cp zout/overlayo.cim ../overlayo.sys
#cp zout/overlayp.cim ../overlayp.sys
#cp zout/overlayt.cim ../overlayt.sys
#cp zout/keyboard.cmd ../KEYBOARD.CMD

echo Copying Files to FreHD

cp zout/boot.cmd     ~/Documents/FreHD/frehd.rom
cp zout/boot.cim     ~/Documents/FreHD/SYS/BOOT.SYS
cp zout/sys0p.cmd    ~/Documents/FreHD/SYS/SYSP.sys
cp zout/sys0f.cmd    ~/Documents/FreHD/SYS/SYS0.sys
cp zout/overlayb.cim ~/Documents/FreHD/SYS/overlayb.sys
cp zout/overlayc.cim ~/Documents/FreHD/SYS/overlayc.sys
cp zout/overlayd.cim ~/Documents/FreHD/SYS/overlayd.sys
cp zout/overlaye.cim ~/Documents/FreHD/SYS/overlaye.sys
cp zout/overlayf.cim ~/Documents/FreHD/SYS/overlayf.sys
cp zout/overlayg.cim ~/Documents/FreHD/SYS/overlayg.sys
cp zout/overlayh.cim ~/Documents/FreHD/SYS/overlayh.sys
cp zout/overlayi.cim ~/Documents/FreHD/SYS/overlayi.sys
cp zout/overlayl.cim ~/Documents/FreHD/SYS/overlayl.sys
cp zout/overlayo.cim ~/Documents/FreHD/SYS/overlayo.sys
cp zout/overlayp.cim ~/Documents/FreHD/SYS/overlayp.sys
cp zout/overlayt.cim ~/Documents/FreHD/SYS/overlayt.sys
cp zout/keyboard.cmd ~/Documents/FreHD/KEYBOARD.CMD

echo TRS80GP

open -a trs80gp --args -m1 -dx \
  -frehd -frehd_dir ~/Documents/FreHD \
  -rom ~/GITHUB/TRS-80-ROMS/MDL1REV4.bin \
#  -frehd_patch \

if mount | grep -q "/Volumes/KDOS"; then

echo Copying Files to KDOS

cp zout/boot.cmd     /Volumes/KDOS/frehd.rom
cp zout/boot.cim     /Volumes/KDOS/SYS/BOOT.SYS
cp zout/sys0p.cmd    /Volumes/KDOS/SYS/SYSP.sys
cp zout/sys0f.cmd    /Volumes/KDOS/SYS/SYS0.sys
cp zout/overlayb.cim /Volumes/KDOS/SYS/overlayb.sys
cp zout/overlayc.cim /Volumes/KDOS/SYS/overlayc.sys
cp zout/overlayd.cim /Volumes/KDOS/SYS/overlayd.sys
cp zout/overlaye.cim /Volumes/KDOS/SYS/overlaye.sys
cp zout/overlayf.cim /Volumes/KDOS/SYS/overlayf.sys
cp zout/overlayg.cim /Volumes/KDOS/SYS/overlayg.sys
cp zout/overlayh.cim /Volumes/KDOS/SYS/overlayh.sys
cp zout/overlayi.cim /Volumes/KDOS/SYS/overlayi.sys
cp zout/overlayl.cim /Volumes/KDOS/SYS/overlayl.sys
cp zout/overlayo.cim /Volumes/KDOS/SYS/overlayo.sys
cp zout/overlayp.cim /Volumes/KDOS/SYS/overlayp.sys
cp zout/overlayt.cim /Volumes/KDOS/SYS/overlayt.sys
cp zout/keyboard.cmd /Volumes/KDOS/SYS/KEYBOARD.CMD
cp ../DOC/*.md /Volumes/KDOS/SYS/DOC
cp ../TEST/*.BAS /Volumes/KDOS/SYS/TEST

echo Unmounting KDOS

diskutil unmount /Volumes/KDOS

fi

#  -b 441C -b 42e0 -b 4492 \
#  -b 443C -b 4428 -b 44420 \

#  -frehd_patch \
#  -b 4420 \
#  -b 4313 \
#  -i '#METEOR\r' \

#  -rom ~/GITHUB/TRS-80/MDL1REV3F.bin \
#  -i 'OPEN "OUTHOUS1.CMD"\r' \
#  -i '#DIR\r' \
