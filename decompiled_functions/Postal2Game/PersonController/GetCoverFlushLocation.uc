Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetCoverFlushLocation'
function GetCoverFlushLocation()
{
	local @NULL projStart;

	G = __NFUN_186__(Gravity);
	ShortestDist = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x1F:

	// End:0x25B [Loop If]
	if(__NFUN_150__(i, GridXSize))
	{
		j = 0;
		J0x35:

		// End:0x251 [Loop If]
		if(__NFUN_150__(j, GridYSize))
		{
			__NFUN_229__(rot(0, 0, 0), X, Y, Z);
			TestFlushOffset.X = __NFUN_175__(__NFUN_171__(GridSize, float(i)), __NFUN_171__(GridSize, float(__NFUN_145__(GridXSize, 2))));
			TestFlushOffset.Y = __NFUN_175__(__NFUN_171__(GridSize, float(j)), __NFUN_171__(GridSize, float(__NFUN_145__(GridYSize, 2))));
			TestFlushLocation = __NFUN_215__(__NFUN_215__(__NFUN_215__(TargetLocation, __NFUN_212__(X, TestFlushOffset.X)), __NFUN_212__(Y, TestFlushOffset.Y)), __NFUN_212__(Z, TestFlushOffset.Z));
			Distance = __NFUN_225__(__NFUN_216__(TestFlushLocation, TargetLocation));
			// End:0x126
			if(__NFUN_179__(Distance, ShortestDist))
			{
				// [Explicit Continue]
				goto J0x247;
			}
			// End:0x148
			if(__NFUN_129__(CanHitTargetWithProjectile(projStart, TestFlushLocation, projSpeed, G)))
			{
				// [Explicit Continue]
				goto J0x247;
			}
			LatStart = projStart;
			LatStart.Z = 0.0000000;
			LatEnd = TestFlushLocation;
			LatEnd.Z = 0.0000000;
			dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
			dy = __NFUN_175__(TestFlushLocation.Z, projStart.Z);
			TestTrajectoryPitch = float(GetTrajectoryPitch(dx, dy, projSpeed, G, bUseHigherArc));
			MaxHeight = GetMaxProjectileHeight(int(TestTrajectoryPitch), projSpeed, G);
			HeightTestStart = projStart;
			__NFUN_184__(HeightTestStart.Z, MaxHeight);
			// End:0x247
			if(__NFUN_130__(__NFUN_548__(TargetLocation, TestFlushLocation), __NFUN_548__(TestFlushLocation, HeightTestStart)))
			{
				ShortestDist = Distance;
				CoverFlushLoc = TestFlushLocation;
			}
			J0x247:

			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x35;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1F;
	}
	return CoverFlushLoc;
	return;
}
