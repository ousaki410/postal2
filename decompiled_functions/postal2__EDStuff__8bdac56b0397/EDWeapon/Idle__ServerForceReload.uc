Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.Idle.ServerForceReload'
function ServerForceReload()
{
	// End:0x23
	if(HasAmmo())
	{
		// End:0x1C
		if(bThreeStageReload)
		{
			__NFUN_113__('PrepReload');			
		}
		else
		{
			__NFUN_113__('Reloading');
		}
	}
	return;
}
