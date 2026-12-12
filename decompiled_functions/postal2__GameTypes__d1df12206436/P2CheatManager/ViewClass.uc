Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.ViewClass'
exec function ViewClass()
{
	local Class aClass;

	// End:0x3F
	if(__NFUN_132__(__NFUN_114__(P2GameInfo(Outer.Level.Game), none), __NFUN_129__(FPSPlayer(Outer).DebugEnabled())))
	{
		return;
	}
	// End:0x93
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bCheat), __NFUN_119__(Outer.Level.Game, none)), __NFUN_129__(Outer.Level.Game.bCanViewOthers)))
	{
		return;
	}
	first = none;
	// End:0x101
	foreach Outer.__NFUN_304__(aClass, Other)
	{
		// End:0xE0
		if(__NFUN_132__(bFound, __NFUN_114__(first, none)))
		{
			first = Other;
			// End:0xE0
			if(bFound)
			{
				// End:0x101
				break;
			}
		}
		// End:0x100
		if(__NFUN_114__(Other, Outer.ViewTarget))
		{
			bFound = true;
		}		
	}	
	// End:0x1FE
	if(__NFUN_119__(first, none))
	{
		// End:0x189
		if(__NFUN_129__(bQuiet))
		{
			// End:0x15E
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
		// End:0x1EC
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
