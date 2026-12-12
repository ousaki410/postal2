Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.GetAmmoPercent'
static final function GetAmmoPercent()
{
	local @NULL W;

	// End:0x4E
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(W, none), __NFUN_114__(P2AmmoInv(W.AmmoType), none)), P2AmmoInv(W.AmmoType).bInfinite))
	{
		return -1.0000000;
	}
	return __NFUN_246__(__NFUN_172__(float(P2AmmoInv(W.AmmoType).AmmoAmount), float(P2AmmoInv(W.AmmoType).MaxAmmo)), 0.0000000, 1.0000000);
	return;
}
