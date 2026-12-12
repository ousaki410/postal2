Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.PlayReloading'
simulated function PlayReloading()
{
	P2MoCapPawn(Instigator).PlayWeaponReload(self);
	Instigator.__NFUN_264__(ReloadSound, 1, 1.0000000);
	// End:0x46
	if(bThreeStageReload)
	{
		__NFUN_259__(LoopReloadAnim, WeaponSpeedLoopReload);		
	}
	else
	{
		__NFUN_259__(ReloadAnims[int(FireMode)], WeaponSpeedReload, 0.0500000);
	}
	return;
}
