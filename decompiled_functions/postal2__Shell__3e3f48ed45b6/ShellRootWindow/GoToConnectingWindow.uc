Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.GoToConnectingWindow'
function GoToConnectingWindow()
{
	local string Msg1;

	// End:0x36
	if(__NFUN_132__(__NFUN_132__(__NFUN_119__(MenuError(MyMenu), none), __NFUN_119__(MenuUpgrade(MyMenu), none)), __NFUN_119__(MenuPassword(MyMenu), none)))
	{
		return;
	}
	// End:0x88
	if(__NFUN_119__(MenuConnecting(MyMenu), none))
	{
		// End:0x86
		if(__NFUN_154__(__NFUN_126__(__NFUN_235__(Msg2), __NFUN_235__("Index")), -1))
		{
			MenuConnecting(MyMenu).SetStatus(Msg1, Msg2, bDownloading);
		}
		return;
	}
	FreshJumpToMenu(Class'Shell.MenuConnecting');
	SetLoadingTexture(Msg2);
	MenuConnecting(MyMenu).SetStatus(Msg1, Msg2, bDownloading);
	LastConfirmTime = 0.0000000;
	LastBackTime = 0.0000000;
	return;
}
