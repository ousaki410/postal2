Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPuddle.FindBestStartPos'
function FindBestStartPos()
{
	local @NULL FPuddle;

	PrevPos = Location;
	NextPos = Location;
	__NFUN_184__(NextPos.X, UseColRadius);
	// End:0x53
	if(__NFUN_119__(__NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false), none))
	{
		StartPos = HitPos;		
	}
	else
	{
		StartPos = NextPos;
	}
	NextPos = Location;
	__NFUN_185__(NextPos.X, UseColRadius);
	// End:0xA7
	if(__NFUN_119__(__NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false), none))
	{
		__NFUN_223__(StartPos, HitPos);		
	}
	else
	{
		__NFUN_223__(StartPos, NextPos);
	}
	NextPos = Location;
	__NFUN_184__(NextPos.Y, UseColRadius);
	// End:0xFC
	if(__NFUN_119__(__NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false), none))
	{
		__NFUN_223__(StartPos, HitPos);		
	}
	else
	{
		__NFUN_223__(StartPos, NextPos);
	}
	NextPos = Location;
	__NFUN_185__(NextPos.Y, UseColRadius);
	// End:0x151
	if(__NFUN_119__(__NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false), none))
	{
		__NFUN_223__(StartPos, HitPos);		
	}
	else
	{
		__NFUN_223__(StartPos, NextPos);
	}
	__NFUN_267__(__NFUN_214__(StartPos, float(4)));
	return;
}
