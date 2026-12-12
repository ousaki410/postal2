Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.PropagateMessage'
final function PropagateMessage()
{
	local string Msg;

	Child = LastChildWindow;
	// End:0x48
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(ActiveWindow, none), __NFUN_119__(Child, ActiveWindow)), __NFUN_129__(Child.bTransient)))
	{
		Child = ActiveWindow;
	}
	J0x48:

	// End:0xFF [Loop If]
	if(__NFUN_119__(Child, none))
	{
		Child.bUWindowActive = bUWindowActive;
		// End:0x83
		if(bLeaveOnscreen)
		{
			Child.bLeaveOnscreen = true;
		}
		// End:0xE8
		if(__NFUN_130__(__NFUN_132__(bUWindowActive, Child.bLeaveOnscreen), Child.bAcceptsFocus))
		{
			Child.Message(Msg, MsgLife);
			Child.super(UWindowWindow).PropagateMessage(Msg, MsgLife);
			return true;
		}
		Child = Child.PrevSiblingWindow;
		// [Loop Continue]
		goto J0x48;
	}
	return false;
	return;
}
