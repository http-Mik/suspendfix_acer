# suspendfix
Dracut-Hook für Acer Aspire 3 (A315-56): Zweite SSD wird beim Kaltstart nicht erkannt, erst nach Standby. Der Hook löst im Initramfs einen kurzen Standby mit RTC-Weckalarm aus, wenn die Root-Partition fehlt.

Einbau:
1. Ordner nach /usr/lib/dracut/modules.d/99suspendfix/ kopieren
2. 99-suspendfix.conf nach /etch/dracut.conf.d/
3. ROOTUUID in suspendfix.sh anpassen (findmnt -no UUID /)
4. sudo dracut --force
