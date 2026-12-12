Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.AltFire'
simulated function AltFire()
{
	local float Value;

	// End:0x0D
	if(__NFUN_129__(CanAltFire()))
	{
		return;
	}
	// End:0x1E
	if(__NFUN_129__(RepeatFire()))
	{
		ServerAltFire();
	}
	// End:0x46
	if(__NFUN_130__(__NFUN_150__(int(Role), int(ROLE_Authority)), bUsesAltFire))
	{
		LocalAltFire();
		__NFUN_113__('ClientFiring');
	}
	return;
}
