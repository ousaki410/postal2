Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherProjectile.SetupShot'
function SetupShot()
{
	local bool bHandGrenade;

	// End:0x11
	if(__NFUN_129__(bPlayer))
	{
		SlowDown();
	}
	// End:0x47
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Velocity = GetThrownVelocity(Instigator, Rotation, ThrowMod);
		RandSpin(StartSpinMag);
	}
	MakeSmokeTrail();
	bExplodeOnContact = __NFUN_129__(bAltFire);
	// End:0x70
	if(bHandGrenade)
	{
		SetStaticMesh(GrenadeMesh);
	}
	return;
}
