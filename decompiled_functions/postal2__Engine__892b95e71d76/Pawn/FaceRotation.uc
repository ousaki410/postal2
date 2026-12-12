Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.FaceRotation'
simulated function FaceRotation()
{
	local @NULL NewRotation;

	// End:0x24
	if(__NFUN_154__(int(Physics), int(11)))
	{
		__NFUN_299__(OnLadder.WallDir);		
	}
	else
	{
		// End:0x52
		if(__NFUN_132__(__NFUN_154__(int(Physics), int(1)), __NFUN_154__(int(Physics), int(2))))
		{
			NewRotation.Pitch = 0;
		}
		__NFUN_299__(NewRotation);
	}
	return;
}
