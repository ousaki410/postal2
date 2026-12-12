Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BeanBagGunProjectile.GenExplosion'
simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x6B
	if(__NFUN_130__(__NFUN_119__(Other, none), Other.bStatic))
	{
		OrigLoc = HitLocation;
		WallHitPoint = HitLocation;
		// End:0x68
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
	__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "play"), string(ScissorsWallStick)));
	__NFUN_278__(HitEffect,,, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal))).__NFUN_264__(ScissorsWallStick,,,, TransientSoundRadius, GetRandPitch());
	__NFUN_279__();
	return;
}
