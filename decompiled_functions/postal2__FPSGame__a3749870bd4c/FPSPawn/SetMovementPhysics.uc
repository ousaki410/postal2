Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.SetMovementPhysics'
function SetMovementPhysics()
{
	// End:0x12
	if(__NFUN_154__(int(Physics), int(2)))
	{
		return;
	}
	// End:0x2C
	if(PhysicsVolume.bWaterVolume)
	{
		__NFUN_3970__(3);		
	}
	else
	{
		__NFUN_3970__(1);
	}
	return;
}
