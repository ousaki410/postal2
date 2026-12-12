Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherProjectile.GenExplosion'
simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x56
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Exp = __NFUN_278__(Class'FX.GrenadeExplosion',,, HitLocation);
		Exp.CheckForHitType(Other);
		Exp.ShakeCamera(Exp.ExplosionDamage);
	}
	__NFUN_279__();
	return;
}
