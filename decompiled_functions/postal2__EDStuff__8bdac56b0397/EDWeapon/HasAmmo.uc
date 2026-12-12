Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.HasAmmo'
simulated function HasAmmo()
{
	local bool ReturnValue;

	// End:0x4A
	if(__NFUN_119__(P2AmmoInv(AmmoType), none))
	{
		return __NFUN_132__(__NFUN_132__(P2AmmoInv(AmmoType).bInfinite, __NFUN_151__(AmmoType.AmmoAmount, 0)), __NFUN_151__(int(ReloadCount), 0));
	}
	return;
}
