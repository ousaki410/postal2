Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.GoToErrorWindow'
function GoToErrorWindow()
{
	local string Msg1;

	// End:0x2F
	if(__NFUN_132__(__NFUN_132__(bLockErrorWindow, __NFUN_119__(MenuPassword(MyMenu), none)), __NFUN_119__(MenuUpgrade(MyMenu), none)))
	{
		return;
	}
	// End:0xB7
	if(__NFUN_119__(MenuError(MyMenu), none))
	{
		// End:0xB5
		if(__NFUN_132__(__NFUN_130__(__NFUN_123__(Msg1, ""), __NFUN_123__(MenuError(MyMenu).Msg1, Msg1)), __NFUN_130__(__NFUN_123__(Msg2, ""), __NFUN_123__(MenuError(MyMenu).Msg2, Msg2))))
		{
			MenuError(MyMenu).SetupMessageBox(Msg1, Msg2);
		}
		return;
	}
	FreshJumpToMenu(Class'Shell.MenuError');
	MenuError(MyMenu).SetupMessageBox(Msg1, Msg2);
	// End:0xF1
	if(bLock)
	{
		bLockErrorWindow = true;
	}
	LastConfirmTime = 0.0000000;
	LastBackTime = 0.0000000;
	return;
}
