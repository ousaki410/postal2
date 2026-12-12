Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.Reloading.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x6B
	if(__NFUN_129__(P2AmmoInv(AmmoType).bInfinite))
	{
		TopUpAmount = __NFUN_249__(__NFUN_147__(int(default.ReloadCount), int(ReloadCount)), AmmoType.AmmoAmount);
		__NFUN_135__(ReloadCount, byte(TopUpAmount));
		P2AmmoInv(AmmoType).UseAmmoForShot(float(TopUpAmount));		
	}
	else
	{
		ReloadCount = default.ReloadCount;
	}
	__NFUN_113__('Idle');
	return;
}
