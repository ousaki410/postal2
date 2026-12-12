Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LevelInfo.RemovePhysicsVolume'
simulated function RemovePhysicsVolume()
{
	local @NULL DeletedPhysicsVolume;

	V = PhysicsVolumeList;
	J0x0B:

	// End:0x88 [Loop If]
	if(__NFUN_119__(V, none))
	{
		// End:0x66
		if(__NFUN_114__(V, DeletedPhysicsVolume))
		{
			// End:0x47
			if(__NFUN_114__(Prev, none))
			{
				PhysicsVolumeList = V.NextPhysicsVolume;				
			}
			else
			{
				Prev.NextPhysicsVolume = V.NextPhysicsVolume;
			}
			return;
		}
		Prev = V;
		V = V.NextPhysicsVolume;
		// [Loop Continue]
		goto J0x0B;
	}
	return;
}
