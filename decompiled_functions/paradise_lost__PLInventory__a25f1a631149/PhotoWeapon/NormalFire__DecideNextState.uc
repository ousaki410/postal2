Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PhotoWeapon.NormalFire.DecideNextState'
function DecideNextState()
{
	// End:0x22
	if(__NFUN_132__(__NFUN_129__(bHasAskedSomeone), __NFUN_114__(AskedPawnController, none)))
	{
		__NFUN_113__('ReturnToIdle');		
	}
	else
	{
		__NFUN_113__('WaitForResponse');
	}
	return;
}
