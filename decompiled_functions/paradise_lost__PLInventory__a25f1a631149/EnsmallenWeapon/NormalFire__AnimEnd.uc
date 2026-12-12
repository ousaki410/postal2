Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenWeapon.NormalFire.AnimEnd'
function AnimEnd()
{
	local int Channel;

	// End:0x47
	if(__NFUN_181__(LastFireTimeSeconds, Level.TimeSeconds))
	{
		DoHit(TraceAccuracy, 0.0000000, 0.0000000);
		// End:0x40
		if(bMadeContact)
		{
			__NFUN_113__('Inject');			
		}
		else
		{
			__NFUN_113__('Missed');
		}
	}
	return;
}
