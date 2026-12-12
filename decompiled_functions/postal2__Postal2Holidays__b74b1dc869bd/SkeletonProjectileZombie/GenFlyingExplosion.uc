Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonProjectileZombie.GenFlyingExplosion'
simulated function GenFlyingExplosion()
{
	local @NULL HitLocation;

	// End:0x8A
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Exp = VomitExplosion(__NFUN_278__(explflyclass, GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal))));
		// End:0x8A
		if(__NFUN_119__(Exp, none))
		{
			Exp.ExplosionDamage = usedamage;
			Exp.AddVelocity(__NFUN_214__(Velocity, float(2)));
			Exp.ForceLocation = HitLocation;
		}
	}
	__NFUN_279__();
	return;
}
