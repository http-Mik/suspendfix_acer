# suspendfix

Dracut hook for Acer Aspire 3 (A315-56): Secondary SSD is not detected on cold boot, only after suspend. The hook triggers a brief suspend with an RTC wake alarm in the initramfs if the root partition is missing.

How to Use:
1. Copy Folder to /usr/lib/dracut/modules.d/99suspendfix/
2. 99-suspendfix.conf to /etch/dracut.conf.d/
3. Adjust ROOTUUID in suspendfix.sh (findmnt -no UUID /)
4. sudo dracut --force

---------
Dracut-Hook für Acer Aspire 3 (A315-56): Zweite SSD wird beim Kaltstart nicht erkannt, erst nach Standby. Der Hook löst im Initramfs einen kurzen Standby mit RTC-Weckalarm aus, wenn die Root-Partition fehlt.

Einbau:
1. Ordner nach /usr/lib/dracut/modules.d/99suspendfix/ kopieren
2. 99-suspendfix.conf nach /etch/dracut.conf.d/
3. ROOTUUID in suspendfix.sh anpassen (findmnt -no UUID /)
4. sudo dracut --force
