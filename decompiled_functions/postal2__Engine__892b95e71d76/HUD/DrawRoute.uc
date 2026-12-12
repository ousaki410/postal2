Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.DrawRoute'
simulated function DrawRoute()
{
	local int i;

	C = Pawn(PlayerOwner.ViewTarget).Controller;
	// End:0x2F
	if(__NFUN_114__(C, none))
	{
		return;
	}
	// End:0x6C
	if(__NFUN_119__(C.CurrentPath, none))
	{
		Start = C.CurrentPath.Start.Location;		
	}
	else
	{
		Start = PlayerOwner.ViewTarget.Location;
	}
	RealStart = Start;
	// End:0xFA
	if(C.bAdjusting)
	{
		Draw3DLine(C.Pawn.Location, C.AdjustLoc, Class'Engine.Canvas'.static.MakeColor(255, 0, 255));
		Start = C.AdjustLoc;
	}
	// End:0x2CA
	if(__NFUN_132__(__NFUN_114__(C, PlayerOwner), __NFUN_130__(__NFUN_114__(C.MoveTarget, C.RouteCache[0]), __NFUN_119__(C.MoveTarget, none))))
	{
		// End:0x1EE
		if(__NFUN_130__(__NFUN_114__(C, PlayerOwner), __NFUN_218__(C.Destination, vect(0.0000000, 0.0000000, 0.0000000))))
		{
			// End:0x1D4
			if(C.__NFUN_521__(C.Destination))
			{
				Draw3DLine(C.Pawn.Location, C.Destination, Class'Engine.Canvas'.static.MakeColor(255, 255, 255));
				return;
			}
			C.__NFUN_518__(C.Destination);
		}
		i = 0;
		J0x1F5:

		// End:0x290 [Loop If]
		if(__NFUN_150__(i, 16))
		{
			// End:0x21E
			if(__NFUN_114__(C.RouteCache[i], none))
			{
				// [Explicit Break]
				goto J0x290;
			}
			bPath = true;
			Draw3DLine(Start, C.RouteCache[i].Location, Class'Engine.Canvas'.static.MakeColor(0, 255, 0));
			Start = C.RouteCache[i].Location;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1F5;
		}
		J0x290:

		// End:0x2C7
		if(bPath)
		{
			Draw3DLine(RealStart, C.Destination, Class'Engine.Canvas'.static.MakeColor(255, 255, 255));
		}		
	}
	else
	{
		// End:0x321
		if(__NFUN_218__(PlayerOwner.ViewTarget.Velocity, vect(0.0000000, 0.0000000, 0.0000000)))
		{
			Draw3DLine(RealStart, C.Destination, Class'Engine.Canvas'.static.MakeColor(255, 255, 255));
		}
	}
	// End:0x332
	if(__NFUN_114__(C, PlayerOwner))
	{
		return;
	}
	// End:0x366
	if(__NFUN_119__(C.Focus, none))
	{
		End = C.Focus.Location;		
	}
	else
	{
		End = C.FocalPoint;
	}
	Draw3DLine(__NFUN_215__(PlayerOwner.ViewTarget.Location, __NFUN_213__(Pawn(PlayerOwner.ViewTarget).BaseEyeHeight, vect(0.0000000, 0.0000000, 1.0000000))), End, Class'Engine.Canvas'.static.MakeColor(255, 0, 0));
	return;
}
