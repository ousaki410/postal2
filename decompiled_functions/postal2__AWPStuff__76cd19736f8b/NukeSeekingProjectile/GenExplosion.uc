Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukeSeekingProjectile.GenExplosion'
function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x12
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		return;
	}
	// End:0x8A
	if(__NFUN_130__(__NFUN_119__(Other, none), Other.bStatic))
	{
		OrigLoc = HitLocation;
		WallHitPoint = __NFUN_216__(HitLocation, __NFUN_213__(float(50), HitNormal));
		// End:0x87
		if(__NFUN_114__(__NFUN_277__(HitLocation, HitNormal, WallHitPoint, HitLocation), none))
		{
			HitLocation = OrigLoc;
			WallHitPoint = OrigLoc;
		}		
	}
	else
	{
		WallHitPoint = HitLocation;
	}
	Exp = __NFUN_278__(Class'AWPStuff.MiniNukeExplosion', GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal)));
	Exp.CheckForHitType(Other);
	Exp.ShakeCamera(Exp.ExplosionDamage);
	Exp.ForceLocation = WallHitPoint;
	// End:0x197
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(P2Player(Instigator.Controller), none)), __NFUN_114__(P2Player(Instigator.Controller).ViewTarget, self)))
	{
		// End:0x16A
		if(__NFUN_119__(FPSPawn(Other), none))
		{
			ViewThing = Other;			
		}
		else
		{
			ViewThing = Exp;
		}
		P2Player(Instigator.Controller).RocketDetonated(ViewThing);
	}
	__NFUN_279__();
	return;
}
