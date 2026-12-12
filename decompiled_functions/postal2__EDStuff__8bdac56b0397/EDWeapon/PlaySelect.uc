Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.PlaySelect'
simulated function PlaySelect()
{
	bForceFire = false;
	bForceAltFire = false;
	// End:0x46
	if(__NFUN_132__(__NFUN_129__(__NFUN_282__()), __NFUN_129__(AnimIsInGroup(0, GetPlaySelectAnim()))))
	{
		__NFUN_259__(SelectAnims[int(FireMode)], WeaponSpeedLoad, 0.0000000);
	}
	// End:0x92
	if(__NFUN_132__(__NFUN_114__(P2Player(Instigator.Controller), none), __NFUN_129__(P2Pawn(Instigator).bPlayerStarting)))
	{
		Instigator.__NFUN_264__(SelectSound, 1, 1.0000000);
	}
	return;
}
