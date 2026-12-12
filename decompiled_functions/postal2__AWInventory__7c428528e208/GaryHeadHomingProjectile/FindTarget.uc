Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadHomingProjectile.FindTarget'
function FindTarget()
{
	local @NULL endpt;

	stpt = __NFUN_215__(Location, __NFUN_213__(__NFUN_171__(float(2), CollisionRadius), Vector(Rotation)));
	endpt = __NFUN_215__(Location, __NFUN_213__(float(1500), Vector(Rotation)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, endpt, stpt, true);
	// End:0x8B
	if(__NFUN_130__(__NFUN_119__(Pawn(HitActor), none), __NFUN_119__(HitActor, Owner)))
	{
		SetTarget(HitActor);		
	}
	else
	{
		// End:0xA1
		if(__NFUN_114__(HitActor, none))
		{
			HitLocation = endpt;
		}
		// End:0x152
		foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, 1500.0000000, HitLocation)
		{
			// End:0x151
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, Instigator), __NFUN_151__(CheckP.Health, 0)), __NFUN_129__(CheckP.bPlayerIsFriend)))
			{
				// End:0x10F
				if(__NFUN_114__(keepp, none))
				{
					keepp = CheckP;
					// End:0x151
					continue;
				}
				CheckDist = __NFUN_225__(__NFUN_216__(CheckP.Location, HitLocation));
				// End:0x151
				if(__NFUN_176__(CheckDist, keepdist))
				{
					keepdist = CheckDist;
					keepp = CheckP;
				}
			}			
		}		
		SetTarget(keepp);
	}
	return;
}
