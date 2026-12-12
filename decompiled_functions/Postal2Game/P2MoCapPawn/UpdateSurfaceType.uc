Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.UpdateSurfaceType'
function UpdateSurfaceType()
{
	local @NULL TraceStart;

	// End:0x4F
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Base, none), __NFUN_114__(LevelInfo(Base), none)), __NFUN_155__(int(Base.SurfaceType), int(0))))
	{
		SurfaceType = Base.SurfaceType;		
	}
	else
	{
		TraceStart = Location;
		TraceEnd = __NFUN_216__(TraceStart, __NFUN_212__(vect(0.0000000, 0.0000000, 2.0000000), CollisionHeight));
		HitActor = __NFUN_277__(HitLocation, HitNormal, TraceEnd, TraceStart,,, OutMaterial);
		// End:0xC1
		if(__NFUN_119__(OutMaterial, none))
		{
			SurfaceType = OutMaterial.SurfaceType;			
		}
		else
		{
			// End:0xE0
			if(__NFUN_119__(HitActor, none))
			{
				SurfaceType = HitActor.SurfaceType;
			}
		}
	}
	return;
}
