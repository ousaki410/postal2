Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LiftCenter.ProceedWithMove'
function ProceedWithMove()
{
	local @NULL Other;

	Start = LiftExit(Other.Anchor);
	// End:0x67
	if(__NFUN_130__(__NFUN_119__(Start, none), __NFUN_155__(int(Start.KeyFrame), 255)))
	{
		// End:0x64
		if(__NFUN_154__(int(MyLift.KeyNum), int(Start.KeyFrame)))
		{
			return true;
		}		
	}
	else
	{
		Dir = __NFUN_216__(Location, Other.Location);
		Dir.Z = 0.0000000;
		Dist2D = __NFUN_225__(Dir);
		// End:0x136
		if(__NFUN_130__(__NFUN_130__(__NFUN_176__(__NFUN_175__(Location.Z, CollisionHeight), __NFUN_174__(__NFUN_175__(Other.Location.Z, Other.CollisionHeight), 35.0000000)), __NFUN_177__(__NFUN_175__(Location.Z, CollisionHeight), __NFUN_175__(__NFUN_175__(Other.Location.Z, Other.CollisionHeight), float(1200)))), __NFUN_176__(Dist2D, MaxDist2D)))
		{
			return true;
		}
	}
	// End:0x164
	if(MyLift.bClosed)
	{
		Other.SetMoveTarget(SpecialHandling(Other));
		return true;
	}
	return false;
	return;
}
