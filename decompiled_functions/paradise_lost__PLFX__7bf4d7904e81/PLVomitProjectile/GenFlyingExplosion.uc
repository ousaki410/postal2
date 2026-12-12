Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.PLVomitProjectile.GenFlyingExplosion'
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
