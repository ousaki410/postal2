Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.DrawWorkshopStatus'
function DrawWorkshopStatus()
{
	local @NULL Canvas;

	WSStatus = Root.GetLevel().SteamGetWorkshopStatus();
	// End:0x87
	if(__NFUN_123__(WSStatus, ""))
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.0200000, Canvas.ClipX), __NFUN_171__(0.0200000, Canvas.ClipY), __NFUN_168__(WorkshopStatus, WSStatus), 1, true, 0);
	}
	return;
}
