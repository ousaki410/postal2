Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.VomitProjectile.GenFlyingExplosion'
simulated function GenFlyingExplosion()
{
	local @NULL HitLocation;

	// End:0x76
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Exp = VomitExplosion(__NFUN_278__(explflyclass, GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal))));
		// End:0x76
		if(__NFUN_119__(Exp, none))
		{
			Exp.AddVelocity(__NFUN_214__(Velocity, float(2)));
			Exp.ForceLocation = HitLocation;
		}
	}
	__NFUN_279__();
	return;
}
