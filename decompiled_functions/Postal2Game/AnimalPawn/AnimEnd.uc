Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.AnimEnd'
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
