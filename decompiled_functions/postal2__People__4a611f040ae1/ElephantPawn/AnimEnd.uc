Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.ElephantPawn.AnimEnd'
simulated event AnimEnd()
{
	local int Channel;

	// End:0x44
	if(bReplicateAnimations)
	{
		// End:0x23
		if(__NFUN_154__(int(Physics), int(2)))
		{
			SimAnimChannel = 1;			
		}
		else
		{
			// End:0x3D
			if(__NFUN_177__(__NFUN_225__(Acceleration), float(1)))
			{
				SimAnimChannel = 2;				
			}
			else
			{
				SimAnimChannel = 0;
			}
		}
	}
	// End:0x62
	if(__NFUN_154__(Channel, 12))
	{
		AnimBlendToAlpha(12, 0.0000000, 0.1000000);
	}
	return;
}
