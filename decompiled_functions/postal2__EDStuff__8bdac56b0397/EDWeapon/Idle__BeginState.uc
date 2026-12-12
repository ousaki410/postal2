Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.Idle.BeginState'
simulated function BeginState()
{
	super.BeginState();
	// End:0x39
	if(__NFUN_130__(__NFUN_129__(Instigator.PressingFire()), FPSPawn(Instigator).bPlayer))
	{
		ShotCountReset();
	}
	// End:0x53
	if(__NFUN_114__(Instigator.Weapon, self))
	{
		ClientIdleCheckFire();
	}
	// End:0x64
	if(__NFUN_129__(HasAmmo()))
	{
		NoAmmo();
	}
	return;
}
