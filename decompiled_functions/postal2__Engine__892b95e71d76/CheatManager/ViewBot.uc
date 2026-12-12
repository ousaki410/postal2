Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.ViewBot'
exec function ViewBot()
{
	local @NULL first;

	C = Outer.Level.ControllerList;
	J0x1D:

	// End:0xC8 [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0xB1
		if(__NFUN_130__(C.__NFUN_303__('AIController'), __NFUN_119__(C.Pawn, none)))
		{
			// End:0x88
			if(__NFUN_132__(bFound, __NFUN_114__(first, none)))
			{
				first = C.Pawn;
				// End:0x88
				if(bFound)
				{
					// [Explicit Break]
					goto J0xC8;
				}
			}
			// End:0xB1
			if(__NFUN_114__(C.Pawn, Outer.ViewTarget))
			{
				bFound = true;
			}
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x1D;
	}
	J0xC8:

	// End:0x122
	if(__NFUN_119__(first, none))
	{
		Outer.SetViewTarget(first);
		Outer.bBehindView = true;
		Outer.ViewTarget.BecomeViewTarget();
		Outer.FixFOV();		
	}
	else
	{
		ViewSelf(true);
	}
	return;
}
