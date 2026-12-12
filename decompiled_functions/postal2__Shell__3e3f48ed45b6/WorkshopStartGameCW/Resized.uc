Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartGameCW.Resized'
function Resized()
{
	Pages.WinWidth = WinWidth;
	Pages.WinHeight = __NFUN_175__(WinHeight, float(24));
	CloseButton.WinLeft = __NFUN_175__(WinWidth, float(52));
	CloseButton.WinTop = __NFUN_175__(WinHeight, float(20));
	ResetButton.WinLeft = __NFUN_175__(WinWidth, float(102));
	ResetButton.WinTop = __NFUN_175__(WinHeight, float(20));
	StartButton.WinLeft = __NFUN_175__(WinWidth, float(152));
	StartButton.WinTop = __NFUN_175__(WinHeight, float(20));
	NoAchievementsWindow.WinLeft = 10.0000000;
	NoAchievementsWindow.WinTop = __NFUN_175__(WinHeight, float(45));
	return;
}
