Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.LoopReload.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x2B
	if(__NFUN_151__(int(ReloadCount), 0))
	{
		// End:0x20
		if(bPumpAfterReload)
		{
			__NFUN_113__('EndReload');			
		}
		else
		{
			super(P2Weapon).Fire(Value);
		}
	}
	return;
}
