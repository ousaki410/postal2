Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.FindWindowUnder'
final function FindWindowUnder()
{
	local float X;

	Child = LastChildWindow;
	J0x0B:

	// End:0x199 [Loop If]
	if(__NFUN_119__(Child, none))
	{
		Child.bUWindowActive = bUWindowActive;
		// End:0x46
		if(bLeaveOnscreen)
		{
			Child.bLeaveOnscreen = true;
		}
		// End:0x182
		if(__NFUN_130__(__NFUN_132__(bUWindowActive, Child.bLeaveOnscreen), __NFUN_132__(__NFUN_242__(WaitModal(), false), __NFUN_114__(Child, ModalWindow))))
		{
			// End:0x182
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_179__(X, Child.WinLeft), __NFUN_178__(X, __NFUN_174__(Child.WinLeft, Child.WinWidth))), __NFUN_179__(Y, Child.WinTop)), __NFUN_178__(Y, __NFUN_174__(Child.WinTop, Child.WinHeight))), __NFUN_129__(Child.CheckMousePassThrough(__NFUN_175__(X, Child.WinLeft), __NFUN_175__(Y, Child.WinTop)))))
			{
				return Child.super(UWindowWindow).FindWindowUnder(__NFUN_175__(X, Child.WinLeft), __NFUN_175__(Y, Child.WinTop));
			}
		}
		Child = Child.PrevSiblingWindow;
		// [Loop Continue]
		goto J0x0B;
	}
	return self;
	return;
}
