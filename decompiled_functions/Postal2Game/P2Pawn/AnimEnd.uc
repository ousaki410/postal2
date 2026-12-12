Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.Dying.AnimEnd'
event AnimEnd()
{
	local int Channel;

	// End:0x56
	if(__NFUN_155__(int(Physics), int(14)))
	{
		// End:0x1D
		if(__NFUN_155__(Channel, 0))
		{
			return;
		}
		// End:0x36
		if(__NFUN_154__(int(Physics), int(0)))
		{
			LieStill();			
		}
		else
		{
			// End:0x56
			if(PhysicsVolume.bWaterVolume)
			{
				bThumped = true;
				LieStill();
			}
		}
	}
	return;
}
