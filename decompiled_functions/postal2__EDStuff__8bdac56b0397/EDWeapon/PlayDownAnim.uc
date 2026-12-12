Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.PlayDownAnim'
simulated function PlayDownAnim()
{
	// End:0x36
	if(__NFUN_119__(FPSPawn(Instigator).MyBodyFire, none))
	{
		__NFUN_259__(DeselectAnims[int(FireMode)], 1000.0000000, 0.0000000);		
	}
	else
	{
		__NFUN_259__(DeselectAnims[int(FireMode)], WeaponSpeedHolster, 0.0500000);
		Instigator.__NFUN_264__(HolsterSound, 1, 1.0000000);
		P2MoCapPawn(Instigator).PlayWeaponDown();
	}
	return;
}
