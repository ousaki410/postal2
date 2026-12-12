Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.GetCoverFlushLocation'
function GetCoverFlushLocation()
{
	local @NULL projStart;

	bThrowMolotov = ShouldUseMolotov();
	// End:0x26
	if(bThrowMolotov)
	{
		G = __NFUN_186__(MolotovGravity);		
	}
	else
	{
		G = __NFUN_186__(GrenadeGravity);
	}
	ShortestDist = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x45:

	// End:0x31D [Loop If]
	if(__NFUN_150__(i, CoverFlushGridXSize))
	{
		j = 0;
		J0x5B:

		// End:0x313 [Loop If]
		if(__NFUN_150__(j, CoverFlushGridYSize))
		{
			TestFlushOffset.X = __NFUN_175__(__NFUN_171__(CoverFlushGridSize, float(i)), __NFUN_171__(CoverFlushGridSize, float(__NFUN_145__(CoverFlushGridXSize, 2))));
			TestFlushOffset.Y = __NFUN_175__(__NFUN_171__(CoverFlushGridSize, float(j)), __NFUN_171__(CoverFlushGridSize, float(__NFUN_145__(CoverFlushGridYSize, 2))));
			TestFlushLocation = __NFUN_215__(Player.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Player.Rotation, TestFlushOffset));
			Distance = __NFUN_225__(__NFUN_216__(TestFlushLocation, Player.Location));
			// End:0x12B
			if(__NFUN_179__(Distance, ShortestDist))
			{
				// [Explicit Continue]
				goto J0x309;
			}
			// End:0x180
			if(__NFUN_130__(__NFUN_129__(Class'Postal2Extras.P2EMath'.static.CanHitTarget(projStart, TestFlushLocation, MolotovThrowSpeed, G)), __NFUN_129__(Class'Postal2Extras.P2EMath'.static.CanHitTarget(projStart, TestFlushLocation, GrenadeThrowSpeed, G))))
			{
				// [Explicit Continue]
				goto J0x309;
			}
			LatStart = projStart;
			LatStart.Z = 0.0000000;
			LatEnd = TestFlushLocation;
			LatEnd.Z = 0.0000000;
			dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
			dy = __NFUN_175__(TestFlushLocation.Z, projStart.Z);
			// End:0x223
			if(bThrowMolotov)
			{
				TestTrajectoryPitch = float(Class'Postal2Extras.P2EMath'.static.GetTrajectoryPitch(dx, dy, MolotovThrowSpeed, G, bMolotovsUseHigherArcsForCoverFlush));				
			}
			else
			{
				TestTrajectoryPitch = float(Class'Postal2Extras.P2EMath'.static.GetTrajectoryPitch(dx, dy, GrenadeThrowSpeed, G, bGrenadesUseHigherArcsForCoverFlush));
			}
			// End:0x286
			if(bThrowMolotov)
			{
				MaxHeight = Class'Postal2Extras.P2EMath'.static.GetMaxProjectileHeight(int(TestTrajectoryPitch), MolotovThrowSpeed, G);				
			}
			else
			{
				MaxHeight = Class'Postal2Extras.P2EMath'.static.GetMaxProjectileHeight(int(TestTrajectoryPitch), GrenadeThrowSpeed, G);
			}
			HeightTestStart = projStart;
			__NFUN_184__(HeightTestStart.Z, MaxHeight);
			// End:0x309
			if(__NFUN_130__(__NFUN_548__(Player.Location, TestFlushLocation), __NFUN_548__(TestFlushLocation, HeightTestStart)))
			{
				ShortestDist = Distance;
				CoverFlushLoc = TestFlushLocation;
			}
			J0x309:

			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x5B;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x45;
	}
	return CoverFlushLoc;
	return;
}
