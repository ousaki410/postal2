Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Dying.AnimEnd'
event AnimEnd()
{
	local int Channel;

	// End:0x0D
	if(__NFUN_155__(Channel, 0))
	{
		return;
	}
	// End:0x26
	if(__NFUN_154__(int(Physics), int(0)))
	{
		LieStill();		
	}
	else
	{
		// End:0x46
		if(PhysicsVolume.bWaterVolume)
		{
			bThumped = true;
			LieStill();
		}
	}
	return;
}
