Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.ViewClass'
exec function ViewClass()
{
	local Class aClass;

	// End:0x54
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bCheat), __NFUN_119__(Outer.Level.Game, none)), __NFUN_129__(Outer.Level.Game.bCanViewOthers)))
	{
		return;
	}
	first = none;
	// End:0xC2
	foreach Outer.__NFUN_304__(aClass, Other)
	{
		// End:0xA1
		if(__NFUN_132__(bFound, __NFUN_114__(first, none)))
		{
			first = Other;
			// End:0xA1
			if(bFound)
			{
				// End:0xC2
				break;
			}
		}
		// End:0xC1
		if(__NFUN_114__(Other, Outer.ViewTarget))
		{
			bFound = true;
		}		
	}	
	// End:0x1BF
	if(__NFUN_119__(first, none))
	{
		// End:0x14A
		if(__NFUN_129__(bQuiet))
		{
			// End:0x11F
			if(__NFUN_119__(Pawn(first), none))
			{
				Outer.ClientMessage(__NFUN_168__(Outer.ViewingFrom, first.GetHumanReadableName()), 'Event');				
			}
			else
			{
				Outer.ClientMessage(__NFUN_168__(Outer.ViewingFrom, string(first)), 'Event');
			}
		}
		Outer.SetViewTarget(first);
		Outer.bBehindView = __NFUN_119__(Outer.ViewTarget, Outer);
		// End:0x1AD
		if(Outer.bBehindView)
		{
			Outer.ViewTarget.BecomeViewTarget();
		}
		Outer.FixFOV();		
	}
	else
	{
		ViewSelf(bQuiet);
	}
	return;
}
