Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Spawner.GetRate'
function GetRate()
{
	local float ReturnValue;

	// End:0x29
	if(bRandomizeRate)
	{
		userate = __NFUN_174__(__NFUN_171__(__NFUN_195__(), SpawnRate), __NFUN_171__(SpawnRate, 0.5000000));		
	}
	else
	{
		userate = SpawnRate;
	}
	return userate;
	return;
}
