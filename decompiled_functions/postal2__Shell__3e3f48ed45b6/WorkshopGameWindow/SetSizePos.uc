Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameWindow.SetSizePos'
function SetSizePos()
{
	// End:0x2D
	if(__NFUN_176__(Root.WinHeight, float(599)))
	{
		SetSize(500.0000000, 468.0000000);		
	}
	else
	{
		SetSize(630.0000000, 580.0000000);
	}
	WinLeft = __NFUN_175__(__NFUN_172__(Root.WinWidth, float(2)), __NFUN_172__(WinWidth, float(2)));
	WinTop = __NFUN_175__(__NFUN_172__(Root.WinHeight, float(2)), __NFUN_172__(WinHeight, float(2)));
	return;
}
