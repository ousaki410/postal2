Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.ExtendTheStream'
function ExtendTheStream()
{
	local @NULL GroundHit;

	// End:0x19C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FTrail, none), __NFUN_129__(FTrail.bPendingDelete)), __NFUN_119__(TrailClass, none)))
	{
		newfuel = __NFUN_278__(TrailClass, MyOwner,, FTrail.LastEndPoint);
		// End:0x19C
		if(__NFUN_119__(newfuel, none))
		{
			FTrail.Prev = newfuel;
			newfuel.Next = FTrail;
			newfuel.Prev = self;
			newfuel.SetLineEnd(newfuel.Location, GroundHit);
			FTrail.UpdateLineEnd(GroundHit);
			FTrail.EndingFeederConnection();
			FTrail = newfuel;
			Next = FTrail;
			FTrail.SetProjectionNormal(HitNormal);
			FTrail.FitToNormal(HitNormal);
			// End:0x149
			if(__NFUN_119__(Instigator, none))
			{
				FTrail.CalcParticleNeed(__NFUN_172__(__NFUN_225__(Instigator.Velocity), float(600)));
			}
			FTrail.SetFluidType(MyType);
			FTrail.StartLineDirection = __NFUN_226__(__NFUN_216__(FTrail.LastEndPoint, FTrail.Location));
			FTrail.Feeder = self;
		}
	}
	return;
}
