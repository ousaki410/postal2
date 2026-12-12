Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.NeedsToReload'
simulated function NeedsToReload()
{
	local bool ReturnValue;

	// End:0x31
	if(bReloadableWeapon)
	{
		return __NFUN_132__(bForceReload, __NFUN_130__(__NFUN_151__(int(default.ReloadCount), 0), __NFUN_154__(int(ReloadCount), 0)));		
	}
	else
	{
		return false;
	}
	return;
}
